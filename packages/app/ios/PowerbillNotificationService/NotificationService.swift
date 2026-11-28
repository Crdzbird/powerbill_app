import UserNotifications

/// Rewrites a broadcast alert before iOS shows it.
///
/// Inside the quiet hours the person chose in the app, the alert is delivered
/// passively and without a sound, so it lands in Notification Center without
/// lighting the screen. Outside them it passes through untouched. The alert is
/// never dropped: the content handler is called on every path, including when
/// the system is about to stop the extension.
final class NotificationService: UNNotificationServiceExtension {
  private var handler: ((UNNotificationContent) -> Void)?
  private var content: UNNotificationContent?

  override func didReceive(
    _ request: UNNotificationRequest,
    withContentHandler contentHandler: @escaping (UNNotificationContent) -> Void
  ) {
    handler = contentHandler
    content = request.content
    if let mutable = request.content.mutableCopy() as? UNMutableNotificationContent {
      if QuietHours.stored().contains(Date()) {
        mutable.interruptionLevel = .passive
        mutable.sound = nil
      }
      content = mutable
    }
    deliver()
  }

  override func serviceExtensionTimeWillExpire() {
    deliver()
  }

  private func deliver() {
    guard let handler, let content else { return }
    self.handler = nil
    handler(content)
  }
}
