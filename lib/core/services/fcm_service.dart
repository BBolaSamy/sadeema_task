import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:injectable/injectable.dart';

@injectable
class FcmService {
  final FirebaseMessaging _firebaseMessaging;

  FcmService(this._firebaseMessaging);

  Future<String> getFcmToken() async {
    try {
      // Request permission for notifications
      await _firebaseMessaging.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );

      // Get the FCM token
      final token = await _firebaseMessaging.getToken();
      return token ?? 'no_token_available';
    } catch (e) {
      // Return a fallback token if FCM is not available
      return 'fcm_token_unavailable';
    }
  }

  Future<void> subscribeToTopic(String topic) async {
    try {
      await _firebaseMessaging.subscribeToTopic(topic);
    } catch (e) {
      // Handle subscription error silently
    }
  }

  Future<void> unsubscribeFromTopic(String topic) async {
    try {
      await _firebaseMessaging.unsubscribeFromTopic(topic);
    } catch (e) {
      // Handle unsubscription error silently
    }
  }
}
