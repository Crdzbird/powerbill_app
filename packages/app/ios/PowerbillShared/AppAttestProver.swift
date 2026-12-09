import CryptoKit
import DeviceCheck
import Foundation

/// App Attest's proof over a challenge, for the app's Flutter bridge and the
/// App Clip alike.
///
/// The first proof for a key is an attestation, which registers the key with
/// the server and costs a round trip to Apple. Every later one is an
/// assertion, made on the device. Both bind `SHA-256(challenge)`.
enum AppAttestProver {
    struct Proof {
        let keyId: String
        let blob: Data
        let isAttestation: Bool
    }

    private static let service = DCAppAttestService.shared
    private static let keychainAccount = "app-attest-key-id"
    private static let attestedAccount = "app-attest-attested"

    static var isSupported: Bool { service.isSupported }

    static func proof(for challenge: Data) async -> Proof? {
        await withCheckedContinuation { continuation in
            proof(for: challenge) { continuation.resume(returning: $0) }
        }
    }

    static func proof(for challenge: Data, completion: @escaping (Proof?) -> Void) {
        guard service.isSupported else { return completion(nil) }
        let clientDataHash = Data(SHA256.hash(data: challenge))

        keyId { keyId in
            guard let keyId else { return completion(nil) }

            if Keychain.read(account: attestedAccount) == nil {
                service.attestKey(keyId, clientDataHash: clientDataHash) { attestation, error in
                    guard let attestation, error == nil else {
                        Keychain.delete(account: keychainAccount)
                        return completion(nil)
                    }
                    Keychain.write(account: attestedAccount, value: "1")
                    completion(Proof(keyId: keyId, blob: attestation, isAttestation: true))
                }
                return
            }

            service.generateAssertion(keyId, clientDataHash: clientDataHash) { assertion, error in
                guard let assertion, error == nil else { return completion(nil) }
                completion(Proof(keyId: keyId, blob: assertion, isAttestation: false))
            }
        }
    }

    private static func keyId(_ completion: @escaping (String?) -> Void) {
        if let existing = Keychain.read(account: keychainAccount) {
            return completion(existing)
        }
        service.generateKey { keyId, error in
            guard let keyId, error == nil else { return completion(nil) }
            Keychain.write(account: keychainAccount, value: keyId)
            Keychain.delete(account: attestedAccount)
            completion(keyId)
        }
    }
}
