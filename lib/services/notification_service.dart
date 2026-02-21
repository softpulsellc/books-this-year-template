import 'package:flutter/foundation.dart';
import 'dart:io' show Platform;
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'device_service.dart';
import 'remote_config_service.dart';
import 'package:dio/dio.dart';

/// Background message handler - must be top-level function
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Handle background messages
  print('Handling background message: ${message.messageId}');
}

/// Service for managing push notifications via Firebase Cloud Messaging.
class NotificationService {
  static const String _fcmTokenKey = 'fcm_token';
  static const String _notificationsEnabledKey = 'notifications_enabled';
  
  static NotificationService? _instance;
  static NotificationService get instance => _instance ??= NotificationService._();
  
  NotificationService._();
  
  FirebaseMessaging? _messaging;
  FirebaseMessaging get messaging => _messaging ??= FirebaseMessaging.instance;
  
  final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();
  final Dio _dio = Dio();
  
  String? _fcmToken;
  bool _isInitialized = false;
  
  /// Get the current FCM token
  String? get fcmToken => _fcmToken;
  
  /// Initialize the notification service
  Future<void> initialize() async {
    if (_isInitialized || kIsWeb) return;
    
    try {
      // Request permission
      await _requestPermission();
      
      // Initialize local notifications
      await _initializeLocalNotifications();
      
      // Get FCM token
      await _getFCMToken();
      
      // Set up message handlers
      _setupMessageHandlers();
      
      // Register background handler
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
      
      _isInitialized = true;
    } catch (e) {
      print('Error initializing NotificationService: $e');
    }
  }
  
  /// Request notification permission
  Future<bool> _requestPermission() async {
    if (kIsWeb) return false;
    final settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
    
    return settings.authorizationStatus == AuthorizationStatus.authorized ||
           settings.authorizationStatus == AuthorizationStatus.provisional;
  }
  
  /// Initialize local notifications plugin
  Future<void> _initializeLocalNotifications() async {
    if (kIsWeb) return;
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );
    
    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );
    
    // Create notification channel for Android
    if (!kIsWeb && Platform.isAndroid) {
      const channel = AndroidNotificationChannel(
        'high_importance_channel',
        'High Importance Notifications',
        description: 'This channel is used for important notifications.',
        importance: Importance.high,
      );
      
      await _localNotifications
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(channel);
    }
  }
  
  /// Handle notification tap
  void _onNotificationTapped(NotificationResponse response) {
    // Handle notification tap - navigate to specific screen if needed
    final payload = response.payload;
    if (payload != null) {
      // Parse payload and navigate
      print('Notification tapped with payload: $payload');
    }
  }
  
  /// Get FCM token and register with backend
  Future<void> _getFCMToken() async {
    if (kIsWeb) return;
    try {
      _fcmToken = await messaging.getToken();
      
      if (_fcmToken != null) {
        await _saveToken(_fcmToken!);
        await _registerTokenWithBackend(_fcmToken!);
      }
      
      // Listen for token refresh
      messaging.onTokenRefresh.listen((newToken) async {
        _fcmToken = newToken;
        await _saveToken(newToken);
        await _registerTokenWithBackend(newToken);
      });
    } catch (e) {
      print('Error getting FCM token: $e');
    }
  }
  
  /// Save token locally
  Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_fcmTokenKey, token);
  }
  
  /// Register FCM token with backend
  Future<void> _registerTokenWithBackend(String token) async {
    if (kIsWeb) return;
    try {
      final deviceId = await DeviceService.instance.getDeviceId();
      final deviceInfo = await DeviceService.instance.getDeviceInfo();
      final config = RemoteConfigService.instance.config;
      
      if (config.backendBaseUrl.isEmpty) return;
      
      await _dio.post(
        '${config.backendBaseUrl}/register-device',
        data: {
          'device_id': deviceId,
          'fcm_token': token,
          'platform': kIsWeb ? 'web' : Platform.operatingSystem,
          'device_info': deviceInfo,
        },
      );
    } catch (e) {
      print('Error registering token with backend: $e');
    }
  }
  
  /// Set up foreground and opened message handlers
  void _setupMessageHandlers() {
    // Handle foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      _showLocalNotification(message);
    });
    
    // Handle when app is opened from notification
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      _handleNotificationOpen(message);
    });
  }
  
  /// Show local notification for foreground messages
  Future<void> _showLocalNotification(RemoteMessage message) async {
    final notification = message.notification;
    if (notification == null) return;
    
    const androidDetails = AndroidNotificationDetails(
      'high_importance_channel',
      'High Importance Notifications',
      channelDescription: 'This channel is used for important notifications.',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );
    
    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );
    
    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );
    
    await _localNotifications.show(
      notification.hashCode,
      notification.title,
      notification.body,
      details,
      payload: message.data.toString(),
    );
  }
  
  /// Handle notification open
  void _handleNotificationOpen(RemoteMessage message) {
    // Navigate to specific screen based on message data
    final data = message.data;
    print('Notification opened with data: $data');
    
    // Example: Navigate based on type
    // if (data['type'] == 'book') {
    //   navigatorKey.currentState?.pushNamed('/book/${data['book_id']}');
    // }
  }
  
  /// Check if notifications are enabled
  Future<bool> areNotificationsEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_notificationsEnabledKey) ?? true;
  }
  
  /// Enable/disable notifications
  Future<void> setNotificationsEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_notificationsEnabledKey, enabled);
    
    if (enabled) {
      await _getFCMToken();
    } else {
      // Optionally unregister from backend
      await _unregisterFromBackend();
    }
  }
  
  /// Unregister device from backend
  Future<void> _unregisterFromBackend() async {
    try {
      final deviceId = await DeviceService.instance.getDeviceId();
      final config = RemoteConfigService.instance.config;
      
      if (config.backendBaseUrl.isEmpty) return;
      
      await _dio.post(
        '${config.backendBaseUrl}/unregister-device',
        data: {'device_id': deviceId},
      );
    } catch (e) {
      print('Error unregistering from backend: $e');
    }
  }
  
  /// Subscribe to a topic
  Future<void> subscribeToTopic(String topic) async {
    await messaging.subscribeToTopic(topic);
  }
  
  /// Unsubscribe from a topic
  Future<void> unsubscribeFromTopic(String topic) async {
    await messaging.unsubscribeFromTopic(topic);
  }
  
  /// Get initial message (if app was opened from terminated state)
  Future<RemoteMessage?> getInitialMessage() async {
    return await messaging.getInitialMessage();
  }
}
