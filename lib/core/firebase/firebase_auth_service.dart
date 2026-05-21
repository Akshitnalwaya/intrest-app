import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../utils/logger.dart';

class FirebaseAuthService {
  FirebaseAuthService(this._firebaseAuth, this._googleSignIn);
  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;

  User? get currentUser => _firebaseAuth.currentUser;
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  Future<UserCredential?> signInWithGoogle() async {
    try {
      AppLogger.info('[AUTH] Step 1: Triggering Google Picker...');
      const scopes = ['email', 'profile', 'openid'];
      final googleUser = await _googleSignIn.authenticate(scopeHint: scopes);

      AppLogger.info('[AUTH] Step 2: Extracting Google ID token...');
      final googleAuth = googleUser.authentication;
      final idToken = googleAuth.idToken;

      if (idToken == null) {
        throw Exception('Google Sign-In failed to provide ID Token');
      }

      AppLogger.info('[AUTH] Step 3: Signing into Firebase using ID Token...');
      final credential = GoogleAuthProvider.credential(idToken: idToken);
      final userCredential = await _firebaseAuth
          .signInWithCredential(credential)
          .timeout(const Duration(seconds: 15));

      AppLogger.info('[AUTH] Step 4: Firebase sign-in successful — ${userCredential.user?.email}');
      return userCredential;
    } on FirebaseAuthException catch (e) {
      AppLogger.error('Firebase Auth Error: ${e.code} - ${e.message}');
      rethrow;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        AppLogger.warning('Google Sign-In cancelled by user');
        return null;
      }
      AppLogger.error('Google Sign-In Exception: ${e.code}');
      rethrow;
    } catch (e) {
      AppLogger.error('Google Sign-In Error: $e');
      rethrow;
    }
  }

  Future<UserCredential?> signInWithApple() async {
    try {
      AppLogger.info('Starting Apple Sign-In...');
      final appleProvider = AppleAuthProvider()
        ..addScope('email')
        ..addScope('name');
      final userCredential = await _firebaseAuth.signInWithProvider(appleProvider);
      AppLogger.info('Apple Sign-In successful: ${userCredential.user?.email}');
      return userCredential;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'canceled' ||
          e.code == 'web-context-cancelled' ||
          (e.message?.contains('canceled') ?? false)) {
        AppLogger.warning('Apple Sign-In cancelled by user');
        return null;
      }
      AppLogger.error('Firebase Auth Error: ${e.code} - ${e.message}');
      rethrow;
    } catch (e) {
      AppLogger.error('Apple Sign-In Error: $e');
      rethrow;
    }
  }

  Future<void> signOut() async {
    try {
      await Future.wait([_firebaseAuth.signOut(), _googleSignIn.signOut()]);
      AppLogger.info('User signed out successfully');
    } catch (e) {
      AppLogger.error('Sign out error: $e');
      rethrow;
    }
  }

  bool isSignedIn() => _firebaseAuth.currentUser != null;
  String? getUserId() => _firebaseAuth.currentUser?.uid;
  String? getUserEmail() => _firebaseAuth.currentUser?.email;
  String? getUserDisplayName() => _firebaseAuth.currentUser?.displayName;
  String? getUserPhotoUrl() => _firebaseAuth.currentUser?.photoURL;
}
