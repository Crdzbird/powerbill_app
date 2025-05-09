package ni.devotion.powerbill

import androidx.core.app.NotificationCompat
import com.onesignal.notifications.INotificationReceivedEvent
import com.onesignal.notifications.INotificationServiceExtension

class PowerbillNotificationService: INotificationServiceExtension {
    override fun onNotificationReceived(event: INotificationReceivedEvent) {
       val notification = event.notification

       notification.setExtender { builder ->
          builder.priority = NotificationCompat.PRIORITY_MAX
          builder.setVisibility(NotificationCompat.VISIBILITY_PUBLIC)
            builder.setStyle(NotificationCompat.BigTextStyle().bigText(notification.body))
            builder.setSmallIcon(R.drawable.ic_notification)
            builder.setAutoCancel(true)
            builder.setContentTitle(notification.title)
            builder.setContentText(notification.body)
       }
       notification.display()
    }
}