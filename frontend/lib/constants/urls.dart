import 'dart:io';

class Urls{
  // For Android emulator, use 10.0.2.2 to access host's localhost
  // For iOS simulator, localhost works
  // For physical devices, use your computer's local IP (e.g., 192.168.1.x)
  static String get baseUrl {
    if (Platform.isAndroid) {
      // Android emulator special IP that maps to host's localhost
      return "http://10.0.2.2:8000";
    } else if (Platform.isIOS) {
      // iOS simulator can use localhost
      return "http://localhost:8000";
    } else {
      // Desktop/web fallback
      return "http://localhost:8000";
    }
  }

  static const String signup="auth/signup";
  static const String login="auth/login";
  static const String isTokenValid="auth/tokenIsValid";
}