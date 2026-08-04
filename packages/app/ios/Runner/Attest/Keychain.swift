import Foundation
import Security

/// The smallest Keychain wrapper that will do.
///
/// Holds the App Attest key id, which is not a secret — but it must survive
/// app updates and must not survive a restore onto a different device, and the
/// Keychain is the only store that gets both right. `ThisDeviceOnly` is the
/// point: a key id restored onto another device names a key that device does
/// not have, and every assertion would fail in a way that looks like a server
/// problem.
enum Keychain {
  private static let service = "ni.devotion.powerbill.attest"

  static func read(account: String) -> String? {
    let query: [String: Any] = [
      kSecClass as String: kSecClassGenericPassword,
      kSecAttrService as String: service,
      kSecAttrAccount as String: account,
      kSecReturnData as String: true,
      kSecMatchLimit as String: kSecMatchLimitOne,
    ]
    var item: CFTypeRef?
    guard SecItemCopyMatching(query as CFDictionary, &item) == errSecSuccess,
          let data = item as? Data
    else { return nil }
    return String(data: data, encoding: .utf8)
  }

  static func write(account: String, value: String) {
    delete(account: account)
    let attributes: [String: Any] = [
      kSecClass as String: kSecClassGenericPassword,
      kSecAttrService as String: service,
      kSecAttrAccount as String: account,
      kSecValueData as String: Data(value.utf8),
      kSecAttrAccessible as String: kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly,
    ]
    SecItemAdd(attributes as CFDictionary, nil)
  }

  static func delete(account: String) {
    let query: [String: Any] = [
      kSecClass as String: kSecClassGenericPassword,
      kSecAttrService as String: service,
      kSecAttrAccount as String: account,
    ]
    SecItemDelete(query as CFDictionary)
  }
}
