import CryptoKit
import Foundation
import Security

/// The install's P-256 signing key, held by the Secure Enclave.
///
/// The key's wrapped form, which only this device's Secure Enclave can use,
/// lives in the keychain. In the app and the widget that is the shared app
/// group, so the widget signs with the key the app registered. The App Clip
/// has no app group and keeps its own key.
///
/// A registration makes a pending key, or reuses the current one, and only a
/// commit after the server accepted it makes it current.
enum DeviceKey {
    private static let service = "ni.devotion.powerbill.device-key"
    private static let appGroup = "group.ni.devotion.powerbill"
    private static let currentAccount = "current"
    private static let pendingAccount = "pending"
    private static let expiresAccount = "expires-at"

    /// The current key's DER SubjectPublicKeyInfo and expiry in epoch
    /// milliseconds, or nil before a commit.
    static func current() -> (publicKey: Data, expiresAt: Int64?)? {
        guard let key = load(currentAccount) else { return nil }
        let expires = read(expiresAccount).flatMap { Int64(String(decoding: $0, as: UTF8.self)) }
        return (key.publicKey.derRepresentation, expires)
    }

    /// The public key a registration should prove: the current key when
    /// there is one, otherwise a pending key, made now if needed.
    static func create() -> Data? {
        if let key = load(currentAccount) ?? load(pendingAccount) {
            return key.publicKey.derRepresentation
        }
        guard
            SecureEnclave.isAvailable,
            let access = SecAccessControlCreateWithFlags(
                nil, kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly, .privateKeyUsage, nil),
            let key = try? SecureEnclave.P256.Signing.PrivateKey(accessControl: access),
            write(pendingAccount, key.dataRepresentation)
        else { return nil }
        return key.publicKey.derRepresentation
    }

    /// Makes the pending key, if any, current, registered until [expiresAt].
    static func commit(expiresAt: Int64) -> Bool {
        if let pending = read(pendingAccount) {
            guard write(currentAccount, pending) else { return false }
            delete(pendingAccount)
        }
        guard read(currentAccount) != nil else { return false }
        return write(expiresAccount, Data(String(expiresAt).utf8))
    }

    /// The DER ECDSA P-256 SHA-256 signature of [message] by the current key.
    static func sign(_ message: Data) -> Data? {
        try? load(currentAccount)?.signature(for: message).derRepresentation
    }

    /// How the server names a key: base64url, unpadded, of SHA-256 over its
    /// DER SubjectPublicKeyInfo.
    static func id(of publicKey: Data) -> String {
        Data(SHA256.hash(data: publicKey)).base64URL
    }

    private static func load(_ account: String) -> SecureEnclave.P256.Signing.PrivateKey? {
        read(account).flatMap { try? SecureEnclave.P256.Signing.PrivateKey(dataRepresentation: $0) }
    }

    private static var group: String? {
        FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: appGroup) == nil
            ? nil : appGroup
    }

    private static func query(_ account: String) -> [String: Any] {
        var query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
        ]
        if let group { query[kSecAttrAccessGroup as String] = group }
        return query
    }

    private static func read(_ account: String) -> Data? {
        var lookup = query(account)
        lookup[kSecReturnData as String] = true
        lookup[kSecMatchLimit as String] = kSecMatchLimitOne
        var item: CFTypeRef?
        guard SecItemCopyMatching(lookup as CFDictionary, &item) == errSecSuccess else { return nil }
        return item as? Data
    }

    private static func write(_ account: String, _ value: Data) -> Bool {
        delete(account)
        var item = query(account)
        item[kSecValueData as String] = value
        item[kSecAttrAccessible as String] = kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly
        return SecItemAdd(item as CFDictionary, nil) == errSecSuccess
    }

    private static func delete(_ account: String) {
        SecItemDelete(query(account) as CFDictionary)
    }
}

extension Data {
    /// Base64url without padding.
    var base64URL: String {
        base64EncodedString()
            .replacingOccurrences(of: "+", with: "-")
            .replacingOccurrences(of: "/", with: "_")
            .replacingOccurrences(of: "=", with: "")
    }
}
