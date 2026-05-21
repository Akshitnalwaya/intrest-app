import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/shared_pref.dart';
import '../../../../core/firebase/firebase_auth_service.dart';
import '../../../../core/utils/logger.dart';
import '../../../../core/utils/resources/data_state.dart';
import '../../../../domain/model/request/google_signin_request_model.dart';
import '../../../../domain/repositories/google_signin_repository.dart';
import '../../../../domain/repositories/user_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(
    this._firebaseAuthService,
    this._googleSigninRepository,
    this._userRepository,
    this._prefs,
  ) : super(const AuthState()) {
    on<SignInWithGoogleEvent>(_onSignInWithGoogle);
    on<SignInWithAppleEvent>(_onSignInWithApple);
    on<SignOutEvent>(_onSignOut);
    on<DeleteAccountEvent>(_onDeleteAccount);
    on<CheckAuthStatusEvent>(_onCheckAuthStatus);
  }

  final FirebaseAuthService _firebaseAuthService;
  final GoogleSigninRepository _googleSigninRepository;
  final UserRepository _userRepository;
  final SharedPreferences _prefs;

  Future<void> _onSignInWithGoogle(
    SignInWithGoogleEvent event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(state.copyWith(status: AuthStatus.loading));
      AppLogger.info('Attempting Google Sign-In...');

      final userCredential = await _firebaseAuthService.signInWithGoogle();
      if (userCredential == null) {
        AppLogger.warning('Sign-In cancelled by user');
        emit(state.copyWith(status: AuthStatus.unauthenticated));
        return;
      }

      final idToken = await userCredential.user?.getIdToken();
      if (idToken == null) {
        throw Exception('Failed to retrieve Firebase ID token');
      }

      log('idToken: $idToken');
      AppLogger.info('Sending Firebase ID token to Backend API...');

      final request = GoogleSigninRequestModel(idToken: idToken);
      final response = await _googleSigninRepository.googleSignIn(request: request);

      if (response is DataSuccess && response.data != null) {
        final user = response.data!.user;
        AppLogger.info('Sign-In successful: ${user.email}. Saving token...');
        await _prefs.setString(accessToken, idToken);
        emit(state.copyWith(status: AuthStatus.authenticated, user: user));
      } else {
        throw Exception('Backend API error: ${(response as DataFailed).errorMessage}');
      }
    } catch (e) {
      AppLogger.error('Sign-In error: $e');
      emit(state.copyWith(status: AuthStatus.error, errorMessage: e.toString()));
    }
  }

  Future<void> _onSignInWithApple(
    SignInWithAppleEvent event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(state.copyWith(status: AuthStatus.loading));
      AppLogger.info('Attempting Apple Sign-In...');

      final userCredential = await _firebaseAuthService.signInWithApple();
      if (userCredential == null) {
        AppLogger.warning('Apple Sign-In cancelled by user');
        emit(state.copyWith(status: AuthStatus.unauthenticated));
        return;
      }

      final idToken = await userCredential.user?.getIdToken();
      if (idToken == null) throw Exception('Failed to retrieve Firebase ID token');

      log('idToken (Apple): $idToken');
      final request = GoogleSigninRequestModel(idToken: idToken);
      final response = await _googleSigninRepository.googleSignIn(request: request);

      if (response is DataSuccess && response.data != null) {
        final user = response.data!.user;
        await _prefs.setString(accessToken, idToken);
        emit(state.copyWith(status: AuthStatus.authenticated, user: user));
      } else {
        throw Exception('Backend API error: ${(response as DataFailed).errorMessage}');
      }
    } catch (e) {
      AppLogger.error('Apple Sign-In error: $e');
      emit(state.copyWith(status: AuthStatus.error, errorMessage: e.toString()));
    }
  }

  Future<void> _onSignOut(SignOutEvent event, Emitter<AuthState> emit) async {
    try {
      emit(state.copyWith(status: AuthStatus.loading));
      await _firebaseAuthService.signOut();
      await _prefs.clear();
      emit(const AuthState(status: AuthStatus.unauthenticated));
      AppLogger.info('Sign-Out successful');
    } catch (e) {
      AppLogger.error('Sign-Out error: $e');
      emit(state.copyWith(status: AuthStatus.error, errorMessage: e.toString()));
    }
  }

  Future<void> _onDeleteAccount(
    DeleteAccountEvent event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(state.copyWith(status: AuthStatus.loading));
      final response = await _userRepository.deleteAccount();

      if (response is DataSuccess) {
        await _firebaseAuthService.signOut();
        await _prefs.clear();
        emit(const AuthState(status: AuthStatus.unauthenticated));
      } else {
        throw Exception('Failed to delete account: ${(response as DataFailed).errorMessage}');
      }
    } catch (e) {
      AppLogger.error('Delete account error: $e');
      emit(state.copyWith(status: AuthStatus.error, errorMessage: e.toString()));
    }
  }

  Future<void> _onCheckAuthStatus(
    CheckAuthStatusEvent event,
    Emitter<AuthState> emit,
  ) async {
    try {
      final token = _prefs.getString(accessToken);
      if (token != null && token.isNotEmpty) {
        emit(state.copyWith(status: AuthStatus.authenticated));
      } else {
        emit(state.copyWith(status: AuthStatus.unauthenticated));
      }
    } catch (e) {
      AppLogger.error('Check auth status error: $e');
      emit(state.copyWith(status: AuthStatus.error, errorMessage: e.toString()));
    }
  }
}
