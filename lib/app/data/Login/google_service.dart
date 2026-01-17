import 'package:google_sign_in/google_sign_in.dart';

class GoogleSignInService {
  static const List<String> scopes = ['email'];

  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  bool _isInitialized = false;

  Future<void> _initialize() async {
    if (_isInitialized) return;

    try {
      await _googleSignIn.initialize(
        // Use the Web Client ID from Google Cloud Console
        serverClientId: '421601270775-0gl1hfq86laker7jfj7sb9de6bln6nhi.apps.googleusercontent.com',
      );
      _isInitialized = true;
      print('✅ GoogleSignIn initialized');
    } catch (e) {
      print('❌ Failed to initialize GoogleSignIn: $e');
      rethrow;
    }
  }

  Future<String?> signInAndGetIdToken() async {
    await _initialize();

    try {
      final account = await _googleSignIn.authenticate(
        scopeHint: scopes,
      );

      if (account == null) {
        print('❌ Sign-in canceled by user');
        return null;
      }

      final auth = await account.authentication;
      final idToken = auth.idToken;

      if (idToken == null) {
        print('❌ Failed to get ID token');
        return null;
      }

      print('✅ Signed in: ${account.id}');
      print('✅ Display Name: ${account.displayName}');
      print('✅ ID Token: $idToken');

      // Send idToken to your backend server for verification
      return idToken;
    } on GoogleSignInException catch (e) {
      print('💥 GoogleSignInException: ${e.code} - ${e.description}');
      return null;
    } catch (e) {
      print('💥 Unexpected error: $e');
      return null;
    }
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
    print('✅ Signed out');
  }
}
