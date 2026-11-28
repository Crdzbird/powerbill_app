/// Firebase Cloud Messaging behind a datasource, for the broadcast alerts.
library;

export 'package:firebase_messaging/firebase_messaging.dart'
    show BackgroundMessageHandler, RemoteMessage;

export 'src/fcm_notify_datasource.dart';
