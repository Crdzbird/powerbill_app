package com.example.verygoodcore

import androidx.core.app.NotificationCompat
import androidx.core.content.ContextCompat
import com.example.verygoodcore.power_bill.R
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
            builder.setSmallIcon(R.drawable.ic_notification)
            builder.setAutoCancel(true)
            builder.setContentTitle(notification.title)
            builder.setContentText(notification.body)
           builder.setShowWhen(true)
          builder.setColor(ContextCompat.getColor(
             context,
             R.color.ic_launcher_background
          ))
       }
       notification.display()
    }
}