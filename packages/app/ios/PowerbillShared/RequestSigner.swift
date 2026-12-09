import CryptoKit
import Foundation

/// Signs a request with the install's device key, the way the Dart client's
/// DeviceKeySigner does, for the widget and the App Clip, which fetch prices
/// from Swift.
///
/// The signed message names the request exactly:
///
///     powerbill-request-v1
///     METHOD
///     REQUEST_URI
///     TIMESTAMP
///     hex(sha256(body))
///
/// Without a registered key the request goes out unsigned.
enum RequestSigner {
    static let keyHeader = "X-Device-Key"
    static let timestampHeader = "X-Device-Timestamp"
    static let signatureHeader = "X-Device-Signature"

    static func sign(_ request: inout URLRequest) {
        guard
            let key = DeviceKey.current(),
            let url = request.url,
            let parts = URLComponents(url: url, resolvingAgainstBaseURL: false)
        else { return }

        let timestamp = Int(Date().timeIntervalSince1970)
        let query = parts.percentEncodedQuery.map { "?" + $0 } ?? ""
        let text = message(
            method: request.httpMethod ?? "GET",
            uri: parts.percentEncodedPath + query,
            timestamp: timestamp,
            body: request.httpBody ?? Data()
        )
        guard let signature = DeviceKey.sign(Data(text.utf8)) else { return }
        request.setValue(DeviceKey.id(of: key.publicKey), forHTTPHeaderField: keyHeader)
        request.setValue(String(timestamp), forHTTPHeaderField: timestampHeader)
        request.setValue(signature.base64URL, forHTTPHeaderField: signatureHeader)
    }

    /// The message signed for one request, exactly as the server rebuilds it.
    static func message(method: String, uri: String, timestamp: Int, body: Data) -> String {
        let digest = SHA256.hash(data: body).map { String(format: "%02x", $0) }.joined()
        return "powerbill-request-v1\n\(method)\n\(uri)\n\(timestamp)\n\(digest)"
    }
}
