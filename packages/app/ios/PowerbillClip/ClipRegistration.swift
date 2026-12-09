import CryptoKit
import Foundation

/// Registers the App Clip's own device key before its first fetch.
///
/// The clip is a separate app with its own keychain, so it cannot use the
/// key the full app registered. It follows the same steps as the app's Dart
/// AttestService: a challenge, an App Attest proof over the challenge and
/// the key together, and the server's verify. Any failure leaves the clip
/// fetching unsigned.
enum ClipRegistration {
    private static let renewBefore: Int64 = 7 * 24 * 60 * 60 * 1000
    private static let domain = Data("powerbill-device-key-v1".utf8)

    private struct Envelope<T: Decodable>: Decodable {
        let data: T
    }

    private struct Challenge: Decodable {
        let challenge_id: String
        let challenge: Data
    }

    private struct Registered: Decodable {
        let device_key_id: String?
        let device_key_expires_in: Int64?
    }

    static func ensure() async {
        let now = Int64(Date().timeIntervalSince1970 * 1000)
        if let expires = DeviceKey.current()?.expiresAt, expires - now > renewBefore { return }
        guard
            AppAttestProver.isSupported,
            let challenge: Challenge = await post("/api/attest/challenge", [:]),
            let publicKey = DeviceKey.create(),
            let proof = await AppAttestProver.proof(for: bound(challenge.challenge, publicKey)),
            let registered: Registered = await post("/api/attest/verify", [
                "platform": "ios",
                "challenge_id": challenge.challenge_id,
                "key_id": proof.keyId,
                "assertion": proof.blob.base64EncodedString(),
                "device_key": publicKey.base64EncodedString(),
            ]),
            registered.device_key_id != nil,
            let seconds = registered.device_key_expires_in, seconds > 0
        else { return }
        _ = DeviceKey.commit(expiresAt: now + seconds * 1000)
    }

    /// SHA-256 over the domain, a zero byte, the challenge and the key.
    static func bound(_ challenge: Data, _ publicKey: Data) -> Data {
        Data(SHA256.hash(data: domain + Data([0]) + challenge + publicKey))
    }

    private static func post<T: Decodable>(_ path: String, _ payload: [String: String]) async -> T? {
        let base = ClipFetcher.baseUrl
        guard
            base.hasPrefix("https://"),
            let url = URL(string: base + path),
            let body = try? JSONSerialization.data(withJSONObject: payload)
        else { return nil }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.httpBody = body
        request.timeoutInterval = 15
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        guard
            let (data, response) = try? await URLSession.shared.data(for: request),
            let http = response as? HTTPURLResponse,
            (200..<300).contains(http.statusCode)
        else { return nil }
        return try? JSONDecoder().decode(Envelope<T>.self, from: data).data
    }
}
