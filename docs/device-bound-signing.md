# Device-bound request signing

Status: accepted, in progress. Replaces the shared cb1.public signing key.

## Why

Requests are signed today with one cb1.public secret key that every release
build carries as a compile-time constant (`appSigningKey`, also written into
the widget's and the App Clip's Info.plist). Anyone with the app can read it
out of the binary and sign requests from a script, on any machine, until the
key is rotated, and the next build would carry the new key just as openly.

Encrypting the key, or deriving it from a server seed plus device data, does
not change that. The app has to be able to undo whatever protects the secret,
so the means to undo it ships with the app. Device data such as a serial
number is not readable by apps on current iOS or Android, and on a rooted or
jailbroken device every value the app reads can be faked by hooking the
process.

What does resist a rooted device is a private key that never leaves the
phone's secure hardware, plus a statement from Apple or Google that the key
belongs to a genuine copy of the app on a genuine device. Both platforms
provide that, and the app already uses App Attest and Play Integrity.

## Goals

- A request is accepted only when it is signed by a key that was registered
  through platform attestation.
- The private key cannot be exported, even with root or a jailbreak.
- A token or signature captured in transit cannot be reused.
- Server restarts, deploys and scaling change nothing: all state is in
  Postgres.
- One abusive install can be throttled or revoked without touching others.
- No secret ships inside the app.

## Non-goals

- Stopping a person, or a farm of real devices, from driving the real app.
  Rate limits per device key are the answer to that.
- Detecting a jailbreak. App Attest proves a genuine app on genuine Apple
  hardware and says nothing about a jailbreak.
- Post-quantum request signatures. Secure hardware on both platforms signs
  with P-256 only. A software ML-DSA half would be extractable by exactly the
  attacker this design is about, and a request signature that expires in
  minutes is not exposed to harvest-now, forge-later.

## Overview

1. Registration, once per install and again every 30 days: the app creates a
   P-256 key in secure hardware, proves it with App Attest or Play Integrity
   (plus Android key attestation), and the server stores the public key.
2. Every request carries the key id, a timestamp and an ECDSA signature over
   the request. The server checks the signature against the stored key.

The device key's id replaces any notion of a device serial. It is unique per
install, cannot be copied to another device, needs no permission, and is not
a hardware identifier.

## Keys

| Platform | Where the key lives | Notes |
| --- | --- | --- |
| iOS app and widget | Secure Enclave, CryptoKit `SecureEnclave.P256.Signing.PrivateKey` | The key's wrapped blob is kept in the keychain under the app group `group.ni.devotion.powerbill`, `AfterFirstUnlockThisDeviceOnly`, so the widget can sign. The blob only works with this device's Secure Enclave. |
| iOS App Clip | Secure Enclave, its own key and keychain | Registers on its own. |
| Android app | Android Keystore, EC P-256, StrongBox when the device has it, otherwise TEE | Generated with the server challenge as its attestation challenge. A new key is made for every registration and replaces the old one once the server accepts it. |

Key id: base64url without padding of SHA-256 over the public key's DER
SubjectPublicKeyInfo. 43 characters.

## Registration

1. `POST /api/attest/challenge` returns `challenge_id` and 32 random bytes,
   `challenge`, valid for two minutes and usable once. Unchanged.
2. The app gets a device key and its SPKI. On Android the key is generated
   now, with `setAttestationChallenge(challenge)`, and the app also reads the
   key's attestation certificate chain.
3. The app computes the binding:

   ```text
   bound = SHA-256("powerbill-device-key-v1" || 0x00 || challenge || spki)
   ```

4. The app proves `bound` with the platform. These are the existing bridges,
   handed `bound` where they used to be handed `challenge`:
   - iOS: App Attest `attestKey` the first time, `generateAssertion` after
     that, both with `clientDataHash = SHA-256(bound)`.
   - Android: a Play Integrity token with `nonce = base64url(bound)`.
5. `POST /api/attest/verify` with the existing fields plus:

   ```json
   {
     "device_key": "<base64 DER SPKI>",
     "key_attestation": ["<base64 DER leaf>", "...", "<base64 DER root>"]
   }
   ```

   `key_attestation` is Android only.
6. The server consumes the challenge, recomputes `bound`, and runs the
   existing verifier with `bound` in place of the challenge. For Android it
   also checks the key attestation:
   - the chain verifies up to a pinned Google hardware attestation root;
   - no certificate in the chain is on Google's revocation list;
   - the leaf's public key is `device_key`;
   - the attestation challenge is the server challenge;
   - the attestation application id names the package and its signing
     certificate digest;
   - the key's security level is TEE or StrongBox;
   - verified boot state is `Verified` and the bootloader is locked.
7. On success the server upserts a `DEVICE_KEY` row and answers with the
   existing token response plus:

   ```json
   { "device_key_id": "<key id>", "device_key_expires_in": 2592000 }
   ```

   The app commits the key (Android swaps it in for the previous one) and
   remembers the expiry next to it.

The app registers after the first frame, as attestation does today, when it
has no committed key or its registration ends within 7 days, and again when
the server answers 401 with `device_key_unknown` or `device_key_expired`.

## Signing a request

Headers:

| Header | Value |
| --- | --- |
| `X-Device-Key` | key id |
| `X-Device-Timestamp` | Unix seconds |
| `X-Device-Signature` | base64url DER ECDSA P-256 with SHA-256 |

The signed message:

```text
powerbill-request-v1
METHOD
REQUEST_URI
TIMESTAMP
hex(SHA-256(body))
```

Lines are joined with `\n` and there is no trailing newline. `REQUEST_URI` is
the path and query exactly as sent, as with cb1 today.

The three headers come to about 170 bytes, against about 4.5 KB for a cb1
token.

## Server checks

For every guarded route:

1. All three headers are present and the timestamp is within 5 minutes of the
   server clock.
2. The key id names a row that is not revoked and not expired. Rows are
   cached in process for up to 5 minutes, so a revocation takes effect within
   that time.
3. The signature verifies over the message rebuilt from the request received.
4. The signature has not been seen before within the timestamp window. ECDSA
   signatures can be altered into a second valid form, so the replay key is
   `r` with `s` normalised to the low half of the curve order.

Failures answer 401 with one of four codes, and the report-mode log names the
same cause:

- `device_signature_required`: a header is missing.
- `device_key_unknown`: no such key, or it was revoked.
- `device_key_expired`: the registration ended.
- `device_signature_invalid`: a malformed or out-of-skew timestamp, a bad
  encoding, a signature that does not verify, or a replay.

A database failure while loading a key answers 503 under `enforce` and is not
cached.

The guard runs in the modes the server already uses: `off`, `report` (log
and let through) and `enforce`. It is configured by `DEVICE_SIGNATURE_MODE`.

## Storage

Migration `014_device_keys.sql`:

```sql
CREATE TABLE electricity_tariff_db.DEVICE_KEY (
    KEY_ID         TEXT        PRIMARY KEY,
    PLATFORM       TEXT        NOT NULL,
    PUBLIC_KEY     BYTEA       NOT NULL,
    TIER           TEXT        NOT NULL,
    SECURITY_LEVEL TEXT,
    ATTEST_SUBJECT TEXT        NOT NULL,
    REGISTERED_AT  TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    EXPIRES_AT     TIMESTAMPTZ NOT NULL,
    REVOKED_AT     TIMESTAMPTZ
);
```

`KEY_ID` is stored as `environment:keyid`, as the App Attest table already
does, so a key registered against staging is not trusted by production when
both share a database. The wire format carries the bare key id.

`ATTEST_SUBJECT` is the App Attest key id on iOS and the device key id itself
on Android, where Play Integrity offers nothing per install. Revoking a
subject revokes one install's keys, and a revoked key cannot be registered
again.

## What each threat runs into

| Threat | Result |
| --- | --- |
| Key pulled out of the app binary | There is no key in the binary. |
| Signed request captured in transit | Bound to one method, URI, body and timestamp; a replay is caught by the signature cache. |
| Script on a PC registering a key | Needs an App Attest or Play Integrity proof that only a genuine app on a genuine device can produce. |
| Rooted Android | Unlocked bootloader fails key attestation and Play Integrity device integrity. |
| Key copied off a phone | Secure hardware will not export it. |
| Server restart or new instance | Keys and challenges are in Postgres; nothing is held only in memory except a cache. |
| Abusive install | Revoke its key, or its whole attest subject. |

## What it costs

- Installs that cannot attest cannot register: Android without Google Play
  services, emulators, sideloaded builds, iOS before 14, and the macOS,
  Windows and web builds. Under `enforce` they lose access, so production
  runs `report` until the numbers say otherwise.
- App 1.2.3 and earlier sign nothing. Enforcing before they have aged out
  cuts them off.
- Every registration costs one Play Integrity decode call or, the first time
  on iOS, one App Attest round trip to Apple. Renewal every 30 days keeps
  that small.

## Removed

- The cb1.public signer in the app, the widget and the App Clip, the build
  steps that write the key into Info.plist and embed CipherBird, and the
  `POWERBILL_APP_SIGNING_KEY` settings. The App Clip loses about 5 MB.
- `appsig` on the server, `APP_SIGNATURE_MODE` and `APP_SIGNATURE_KEYS`, and
  the libsodium build stage in the server image.
- The app stops sending `X-Attest-Token`. The server still issues it from
  verify for now.

## Rollout

1. Server: device keys in `report` mode. Deploy before the app.
2. App 1.2.4 with device keys and without any shared secret.
3. Watch the report log for the share of requests that carry a valid device
   signature, by platform and app version.
4. Switch to `enforce` once unsigned traffic is small enough to accept losing.

## Follow-ups

- Rate limits per device key.
- An admin route to revoke a key or an attest subject.
