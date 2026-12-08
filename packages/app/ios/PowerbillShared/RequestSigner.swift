import CryptoKit
import Darwin
import Foundation

/// Signs a request to the PowerBill API the way the app's Dart client does:
/// a CipherBird cb1.public token in `X-App-Token`, its timestamp in
/// `X-App-Timestamp`.
///
/// The token's message is `{"ts":N}`, its footer `{"kid":ID}`, and the
/// request is bound as the implicit assertion:
///
///     METHOD \n REQUEST_URI \n UNIX_TIMESTAMP \n hex(sha256(body))
///
/// The key and its id come from the target's Info.plist, where a build phase
/// writes them from the app's own defines. A build without them, or one whose
/// CipherBird engine cannot be found, sends the request unsigned, exactly as
/// it did before signing existed.
///
/// The engine is opened at run time rather than linked. The widget borrows
/// the framework the app already embeds; the App Clip carries its own copy.
enum RequestSigner {

    static let tokenHeader = "X-App-Token"
    static let timestampHeader = "X-App-Timestamp"

    private static let secretKeyLength = 4096

    private typealias Init = @convention(c) () -> Int32
    private typealias SignLength = @convention(c) (Int, Int) -> Int
    private typealias Sign = @convention(c) (
        UnsafeMutablePointer<UInt8>?, Int, UnsafeMutablePointer<Int>?,
        UnsafePointer<UInt8>?, Int,
        UnsafePointer<UInt8>?, Int,
        UnsafePointer<UInt8>?, Int,
        UnsafePointer<UInt8>?, Int
    ) -> Int32

    private struct Engine {
        let length: SignLength
        let sign: Sign
    }

    private static let engine: Engine? = {
        let bundle = Bundle.main.bundleURL
        let candidates = [
            bundle.appendingPathComponent("Frameworks"),
            bundle.deletingLastPathComponent().deletingLastPathComponent()
                .appendingPathComponent("Frameworks"),
        ].map { $0.appendingPathComponent("CipherBird.framework/CipherBird").path }
        guard
            let handle = candidates.lazy.compactMap({ dlopen($0, RTLD_NOW) }).first,
            let initSymbol = dlsym(handle, "cipherbird_init"),
            let lengthSymbol = dlsym(handle, "cipherbird_cb1_public_sign_len"),
            let signSymbol = dlsym(handle, "cipherbird_cb1_public_sign"),
            unsafeBitCast(initSymbol, to: Init.self)() == 0
        else { return nil }
        return Engine(
            length: unsafeBitCast(lengthSymbol, to: SignLength.self),
            sign: unsafeBitCast(signSymbol, to: Sign.self)
        )
    }()

    /// Adds the token headers to `request` when this build carries a key.
    static func sign(_ request: inout URLRequest, bundle: Bundle = .main) {
        guard
            let encoded = bundle.object(forInfoDictionaryKey: "PowerbillSigningKey") as? String,
            let keyId = bundle.object(forInfoDictionaryKey: "PowerbillSigningKeyId") as? String,
            !keyId.isEmpty,
            let secret = Data(base64Encoded: encoded),
            secret.count == secretKeyLength,
            let url = request.url,
            let parts = URLComponents(url: url, resolvingAgainstBaseURL: false),
            let engine
        else { return }

        let timestamp = Int(Date().timeIntervalSince1970)
        let body = request.httpBody ?? Data()
        let digest = SHA256.hash(data: body).map { String(format: "%02x", $0) }.joined()
        let query = parts.percentEncodedQuery.map { "?" + $0 } ?? ""
        let uri = parts.percentEncodedPath + query
        let method = request.httpMethod ?? "GET"
        let implicit = Data("\(method)\n\(uri)\n\(timestamp)\n\(digest)".utf8)
        let message = Data("{\"ts\":\(timestamp)}".utf8)
        let footer = Data("{\"kid\":\"\(keyId)\"}".utf8)

        guard let token = token(engine, secret, message, footer, implicit) else { return }
        request.setValue(token, forHTTPHeaderField: tokenHeader)
        request.setValue(String(timestamp), forHTTPHeaderField: timestampHeader)
    }

    private static func token(
        _ engine: Engine, _ secret: Data, _ message: Data, _ footer: Data, _ implicit: Data
    ) -> String? {
        let capacity = engine.length(message.count, footer.count)
        guard capacity > 0 else { return nil }
        var out = [UInt8](repeating: 0, count: capacity)
        var written = 0
        let status = secret.withUnsafeBytes { key in
            message.withUnsafeBytes { msg in
                footer.withUnsafeBytes { foot in
                    implicit.withUnsafeBytes { imp in
                        engine.sign(
                            &out, capacity, &written,
                            key.bindMemory(to: UInt8.self).baseAddress, secret.count,
                            msg.bindMemory(to: UInt8.self).baseAddress, message.count,
                            foot.bindMemory(to: UInt8.self).baseAddress, footer.count,
                            imp.bindMemory(to: UInt8.self).baseAddress, implicit.count
                        )
                    }
                }
            }
        }
        guard status == 0, written > 0 else { return nil }
        return String(decoding: out.prefix(written), as: UTF8.self)
    }
}
