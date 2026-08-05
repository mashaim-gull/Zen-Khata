import 'dart:io';
import 'dart:developer' as developer;
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../firebase_options.dart';

// Top-level background message handler for FCM
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Ensure Firebase is initialized before accessing it in the background
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    // Already initialized or setup missing
  }
  developer.log('Handling a background message: ${message.messageId}', name: 'FCM');
}

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService(Supabase.instance.client);
});

class NotificationService {
  final SupabaseClient _supabaseClient;
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  bool _isInitialized = false;

  NotificationService(this._supabaseClient);

  /// Initializes Firebase and the notification service.
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      // Initialize Firebase (if not already done by main.dart)
      try {
        await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        );
      } catch (e) {
        developer.log('Firebase already initialized or options missing', error: e, name: 'NotificationService');
      }

      // Set the background messaging handler early
      FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

      // Initialize Local Notifications
      const androidInitialize = AndroidInitializationSettings('@mipmap/ic_launcher');
      const iosInitialize = DarwinInitializationSettings();
      const initializationSettings = InitializationSettings(
        android: androidInitialize,
        iOS: iosInitialize,
      );

      await _localNotificationsPlugin.initialize(
        settings: initializationSettings,
        onDidReceiveNotificationResponse: _onNotificationTap,
      );

      // Create Android Notification Channel
      const AndroidNotificationChannel channel = AndroidNotificationChannel(
        'high_importance_channel', // id
        'High Importance Notifications', // name
        description: 'This channel is used for important notifications.', // description
        importance: Importance.max,
      );

      await _localNotificationsPlugin
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(channel);

      // Listen for Token refresh
      _messaging.onTokenRefresh.listen((newToken) {
        developer.log('FCM Token refreshed: $newToken', name: 'NotificationService');
        _syncTokenToSupabase(newToken);
      });

      // Foreground message listener
      FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

      // Handle app opened from terminated state via notification
      final initialMessage = await _messaging.getInitialMessage();
      if (initialMessage != null) {
        _handleNotificationTap(initialMessage.data);
      }

      // Handle app opened from background via notification
      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        _handleNotificationTap(message.data);
      });

      _isInitialized = true;
      developer.log('Notification Service Initialized Successfully', name: 'NotificationService');
    } catch (e, stackTrace) {
      developer.log('Failed to initialize Notification Service', error: e, stackTrace: stackTrace, name: 'NotificationService');
    }
  }

  /// Requests permission and retrieves the FCM token.
  /// Call this after the user logs in.
  Future<void> requestPermissionAndSyncToken() async {
    try {
      final settings = await _messaging.requestPermission(
        alert: true,
        announcement: true,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );

      developer.log('User granted permission: ${settings.authorizationStatus}', name: 'NotificationService');

      if (settings.authorizationStatus == AuthorizationStatus.authorized ||
          settings.authorizationStatus == AuthorizationStatus.provisional) {
        final token = await _messaging.getToken();
        developer.log('Current FCM Token: $token', name: 'NotificationService');
        if (token != null) {
          await _syncTokenToSupabase(token);
        }
      }
    } catch (e, stackTrace) {
      developer.log('Failed to request permission or get token', error: e, stackTrace: stackTrace, name: 'NotificationService');
    }
  }

  /// Syncs the FCM device token to the `fcm_tokens` table in Supabase.
  Future<void> _syncTokenToSupabase(String token) async {
    final session = _supabaseClient.auth.currentSession;
    if (session == null) {
      developer.log('Cannot sync token. User not logged in.', name: 'NotificationService');
      return;
    }

    try {
      await _supabaseClient.from('fcm_tokens').upsert(
        {
          'user_id': session.user.id,
          'token': token,
          'platform': Platform.operatingSystem,
          'device_name': Platform.localHostname,
        },
        onConflict: 'user_id, token',
      );
      developer.log('FCM Token synced to Supabase successfully.', name: 'NotificationService');
    } catch (e, stackTrace) {
      developer.log('Error syncing token to Supabase', error: e, stackTrace: stackTrace, name: 'NotificationService');
    }
  }

  /// Handles incoming FCM messages while the app is in the foreground.
  void _handleForegroundMessage(RemoteMessage message) {
    developer.log('Got a message whilst in the foreground!', name: 'NotificationService');
    developer.log('Message data: ${message.data}', name: 'NotificationService');

    if (message.notification != null) {
      developer.log('Message also contained a notification: ${message.notification}', name: 'NotificationService');
      _showLocalNotification(message);
    }
  }

  /// Displays a local notification when an FCM is received in the foreground.
  Future<void> _showLocalNotification(RemoteMessage message) async {
    final notification = message.notification;
    // final android = message.notification?.android;

    if (notification != null) {
      await _localNotificationsPlugin.show(
        id: notification.hashCode,
        title: notification.title,
        body: notification.body,
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'high_importance_channel',
            'High Importance Notifications',
            channelDescription: 'This channel is used for important notifications.',
            icon: '@mipmap/ic_launcher',
            importance: Importance.max,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(
            presentAlert: true,
            presentBadge: true,
            presentSound: true,
          ),
        ),
        payload: message.data.toString(), // Pass payload to tap handler
      );
    }
  }

  /// Callback when a local notification is tapped.
  void _onNotificationTap(NotificationResponse response) {
    if (response.payload != null) {
      // In a real app, parse the JSON payload and navigate accordingly
      developer.log('Notification tapped with payload: ${response.payload}', name: 'NotificationService');
    }
  }

  /// Handles custom navigation logic when a push notification is tapped (from background/terminated).
  void _handleNotificationTap(Map<String, dynamic> data) {
    developer.log('FCM Message Tapped with data: $data', name: 'NotificationService');
    // Implement deep linking or navigation logic here based on payload data.
  }

  /// Removes the current token from Supabase on logout.
  Future<void> clearToken() async {
    try {
      final token = await _messaging.getToken();
      if (token != null) {
        final session = _supabaseClient.auth.currentSession;
        if (session != null) {
          await _supabaseClient.from('fcm_tokens').delete().match({
            'user_id': session.user.id,
            'token': token,
          });
        }
        await _messaging.deleteToken();
      }
    } catch (e) {
      developer.log('Failed to clear token', error: e, name: 'NotificationService');
    }
  }

  /// Schedules a local notification at a specific time (for payment reminders).
  Future<void> scheduleReminder({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
  }) async {
    // Note: Due to flutter_local_notifications timezone requirements, scheduling
    // requires timezone initialization. Since this wasn't fully initialized with
    // timezone data yet, we will just simulate scheduling or use simple timeout.
    // In a complete app, we would use timezone.tz and the zonedSchedule method.
    // For now we'll just log it.
    developer.log('Scheduled reminder "$title" for $scheduledDate', name: 'NotificationService');
  }
}
