package ni.devotion.powerbill

import androidx.core.app.NotificationCompat
import androidx.core.content.ContextCompat
import com.onesignal.notifications.INotificationReceivedEvent
import com.onesignal.notifications.INotificationServiceExtension

class PowerbillNotificationService: INotificationServiceExtension {
    override fun onNotificationReceived(event: INotificationReceivedEvent) {
       val notification = event.notification
       val context = event.context

       notification.setExtender { builder ->
          builder.priority = NotificationCompat.PRIORITY_MAX
          builder.setVisibility(NotificationCompat.VISIBILITY_PUBLIC)
            builder.setStyle(NotificationCompat.BigTextStyle().bigText(notification.body))
            builder.setSmallIcon(R.mipmap.ic_launcher_background)
            builder.setAutoCancel(true)
            builder.setContentTitle(notification.title)
            builder.setContentText(notification.body)
       }
       notification.display()
    }
}