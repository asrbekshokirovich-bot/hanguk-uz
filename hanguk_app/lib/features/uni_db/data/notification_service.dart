import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/analytics/app_events.dart';
import '../../../core/router/app_router.dart';
import '../../entry/data/entry_store.dart';
import '../../university_choices/presentation/university_choices_screen.dart';
import '../../discover/presentation/discover_routes.dart';
import '../../discover/presentation/widgets/app_nav.dart';
import 'notification_store.dart';

const _bgChannelId = 'hanguk_default';

// Separate channel for foreground-generated notifications. Android caches a
// channel's importance at creation time and never upgrades it, so if Firebase
// created hanguk_default before flutter_local_notifications could set it to
// HIGH, foreground heads-up notifications silently fall back to the shade.
// A dedicated channel avoids that trap entirely.
const _fgChannelId = 'hanguk_foreground';

/// The channel names the phone's notification settings list, in the language
/// chosen in the app. They are set at start-up, before any localization
/// context exists, so they come from [EntryStore.initial]; creating a channel
/// again with the same id renames it, so a new language shows on the next
/// launch.
const Map<String, ({String alerts, String general})> _channelNames = {
  'uz': (
    alerts: 'Hanguk ogohlantirishlari',
    general: 'Hanguk bildirishnomalari',
  ),
  'en': (alerts: 'Hanguk alerts', general: 'Hanguk notifications'),
  'ko': (alerts: 'Hanguk 실시간 알림', general: 'Hanguk 알림'),
  'ru': (alerts: 'Оповещения Hanguk', general: 'Уведомления Hanguk'),
  'ky': (alerts: 'Hanguk эскертүүлөрү', general: 'Hanguk билдирмелери'),
};

({String alerts, String general}) get _channelNamesForApp =>
    _channelNames[EntryStore.initial.languageCode] ?? _channelNames['en']!;

final _localNotifications = FlutterLocalNotificationsPlugin();

ProviderContainer? _container;

Future<void> initNotificationService({ProviderContainer? container}) async {
  _container = container;

  const androidSettings =
      AndroidInitializationSettings('@mipmap/launcher_icon');
  // iOS (ushlab qolish P12): the plugin must not ask on its own — the app
  // asks in its own words (GuestPush) or quietly (provisional).
  const darwinSettings = DarwinInitializationSettings(
    requestAlertPermission: false,
    requestBadgePermission: false,
    requestSoundPermission: false,
  );
  const initSettings = InitializationSettings(android: androidSettings, iOS: darwinSettings);
  await _localNotifications.initialize(
    initSettings,
    onDidReceiveNotificationResponse: (response) {
      final payload = response.payload;
      if (payload == null || payload.isEmpty) return;
      try {
        _openFromData(
          (jsonDecode(payload) as Map).cast<String, dynamic>(),
        );
      } catch (e) {
        debugPrint('Notification payload parse failed: $e');
      }
    },
  );

  final androidPlugin = _localNotifications
      .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();

  // Background channel (used by FCM system-tray notifications).
  final bgChannel = AndroidNotificationChannel(
    _bgChannelId,
    _channelNamesForApp.general,
    importance: Importance.high,
  );
  await androidPlugin?.createNotificationChannel(bgChannel);

  // Foreground channel — guaranteed max importance for heads-up display.
  final fgChannel = AndroidNotificationChannel(
    _fgChannelId,
    _channelNamesForApp.alerts,
    importance: Importance.max,
    playSound: true,
    enableVibration: true,
  );
  await androidPlugin?.createNotificationChannel(fgChannel);

  FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

  // Tapping a notification used to do nothing but raise the app — the
  // survey_id the CRM sends was never read. Both entry points matter: one
  // for a backgrounded app, one for a cold start off the notification.
  FirebaseMessaging.onMessageOpenedApp.listen((m) => _openFromData(m.data));
  final initial = await FirebaseMessaging.instance.getInitialMessage();
  if (initial != null) _openFromData(initial.data);

  // Notifications received while backgrounded are written to disk by the
  // background isolate; the in-memory list must be re-read on resume.
  _lifecycleListener ??= AppLifecycleListener(
    onResume: () => _container?.read(notificationStoreProvider.notifier).refresh(),
  );
}

AppLifecycleListener? _lifecycleListener;

/// What a push says about itself, for the analytics: its type ('survey',
/// 'stage', …) and the campaign the CRM sent it under. Nothing else.
@visibleForTesting
Map<String, Object?> pushProps(Map<String, dynamic> data) => {
  'type': data['type'] is String ? data['type'] : null,
  'campaign': data['campaign'] is String ? data['campaign'] : null,
  'kind': data['kind'] is String ? data['kind'] : null,
  'institution_id': data['institution_id'] is String ? data['institution_id'] : null,
};

void _handleForegroundMessage(RemoteMessage message) {
  final notification = message.notification;
  if (notification == null) return;
  AppEvents.track('push_received', props: pushProps(message.data));

  // Save to local history.
  _persistNotification(notification.title, notification.body, message.data);

  // Show heads-up notification.
  try {
    _localNotifications.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      notification.title,
      notification.body,
      NotificationDetails(
        android: AndroidNotificationDetails(
          _fgChannelId,
          _channelNamesForApp.alerts,
          importance: Importance.max,
          priority: Priority.max,
          playSound: true,
          enableVibration: true,
        ),
        iOS: const DarwinNotificationDetails(presentAlert: true, presentBanner: true, presentSound: true),
      ),
      payload: jsonEncode(message.data),
    );
  } catch (e) {
    debugPrint('Foreground notification show failed: $e');
  }
}

/// Routes a tapped notification to whatever it is about. The CRM sends
/// `{type: 'survey', survey_id: ...}`; anything else just opens the app, which
/// is what already happened.
/// Where a tapped push opens: a survey, the university choices screen for a
/// university stage, or the Ariza journey for the other stages
/// (supabase/functions/notify-student-stages). The Bildirishnomalar list
/// opens its cards the same way.
String? notificationRoute(Map<String, dynamic> data) {
  final type = data['type'];
  if (type == 'survey') {
    final surveyId = data['survey_id'];
    return surveyId is String && surveyId.isNotEmpty ? '/surveys/$surveyId' : null;
  }
  if (type == 'stage') {
    final kind = data['kind'];
    const universityKinds = {'university_offered', 'university_confirmed', 'admission_accepted', 'final_university'};
    if (universityKinds.contains(kind)) return kUniversityChoicesPath;
    // An application deadline is about the universities the student chose.
    if (kind == 'deadline') return kUniversityChoicesPath;
    // "Hujjatlaringiz tayyor" opens the documents, not the journey.
    if (kind == 'documents_ready') return '/?tab=${AppTab.documents}';
    return '/';
  }
  // A guest's reminder (notify-guest-reminders): a deadline at a university
  // they saved, or that university's new guideline, opens its page.
  if (type == 'guest_deadline' || type == 'guideline_new') {
    final id = data['institution_id'];
    return id is String && RegExp(r'^[0-9a-fA-F-]{36}$').hasMatch(id)
        ? '/university/$id'
        // The universities list, not the guest home: that opens on the visa
        // check, which has nothing to do with a deadline.
        : discoverTabPath(AppTab.universities);
  }
  return null;
}

void _openFromData(Map<String, dynamic> data) {
  AppEvents.track('push_opened', props: pushProps(data));
  final container = _container;
  if (container == null) return;

  final route = notificationRoute(data);
  if (route == null) return;

  try {
    container.read(appRouterProvider).go(route);
  } catch (e) {
    debugPrint('Notification navigation failed: $e');
  }
}

void _persistNotification(String? title, String? body, Map<String, dynamic> data) {
  if ((title == null || title.isEmpty) && (body == null || body.isEmpty)) return;
  final store = _container?.read(notificationStoreProvider.notifier);
  if (store == null) return;
  store.add(NotificationItem(
    title: title ?? '',
    body: body ?? '',
    receivedAt: DateTime.now(),
    data: data,
  ));
}

/// Called from the background message handler to persist notifications
/// received while the app was in the background.
Future<void> persistBackgroundNotification(RemoteMessage message) async {
  final notification = message.notification;
  if (notification == null) return;
  final title = notification.title ?? '';
  final body = notification.body ?? '';
  if (title.isEmpty && body.isEmpty) return;
  // Runs in the background isolate where no ProviderContainer exists.
  await NotificationStorage.append(NotificationItem(
    title: title,
    body: body,
    receivedAt: DateTime.now(),
    data: message.data,
  ));
}
