import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import 'analytics_service.dart';

/// Firebase Authentication + the user's profile document in Firestore.
///
/// Accounts live in Firebase Auth (console → Authentication → Users).
/// The extra registration details (name, phone) live in Firestore at
/// `users/{uid}` — that document is what a backend reads for profiles;
/// Auth itself only stores email + password hash + display name.
///
/// Requires two one-time console steps (see README §7):
///   1. Authentication → Sign-in method → enable Email/Password.
///   2. Firestore Database → Create database.
class AuthService extends GetxService {
  AuthService(this.enabled);

  /// False until Firebase is configured (flutterfire configure).
  final bool enabled;

  FirebaseAuth get _auth => FirebaseAuth.instance;
  FirebaseFirestore get _db => FirebaseFirestore.instance;

  /// Reactive mirror of the Firebase user. Widgets inside Obx must read
  /// THIS — FirebaseAuth.currentUser is not observable, and an Obx that
  /// reads no observable throws GetX's "improper use" error.
  final Rx<User?> userRx = Rx<User?>(null);

  @override
  void onInit() {
    super.onInit();
    if (enabled) {
      userRx.value = _auth.currentUser;
      _auth.authStateChanges().listen((u) => userRx.value = u);
    }
  }

  User? get currentUser => userRx.value;
  bool get isLoggedIn => userRx.value != null;

  AnalyticsService get _analytics => Get.find<AnalyticsService>();

  void _requireEnabled() {
    if (!enabled) {
      throw Exception(
          'Firebase is not configured yet — run flutterfire configure first.');
    }
  }

  /// Creates the Auth account, sets the display name, and saves the
  /// registration info to Firestore `users/{uid}`.
  Future<void> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    _requireEnabled();
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final user = cred.user!;
    await user.updateDisplayName(name.trim());
    await _db.collection('users').doc(user.uid).set({
      'name': name.trim(),
      'email': email.trim(),
      'phone': phone.trim(),
      'createdAt': FieldValue.serverTimestamp(),
    });
    await _analytics.logSignUp();
    await _analytics.setUserId(user.uid);
    debugPrint('[Auth] registered ${user.email} (${user.uid})');
  }

  /// Signs in with the email/password created by [register].
  Future<void> login({
    required String email,
    required String password,
  }) async {
    _requireEnabled();
    final cred = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    await _analytics.logLogin();
    await _analytics.setUserId(cred.user!.uid);
    debugPrint('[Auth] logged in ${cred.user!.email}');
  }

  Future<void> logout() async {
    if (!enabled) return;
    await _analytics.setUserId(null);
    await _auth.signOut();
  }

  /// Updates the editable profile fields (name, phone) in Firestore and
  /// the Auth display name. Email is the login identity and stays fixed.
  Future<void> updateProfile({
    required String name,
    required String phone,
  }) async {
    _requireEnabled();
    final user = currentUser;
    if (user == null) throw Exception('Not signed in.');
    await user.updateDisplayName(name.trim());
    await _db.collection('users').doc(user.uid).set(
      {'name': name.trim(), 'phone': phone.trim()},
      SetOptions(merge: true),
    );
  }

  /// The Firestore profile saved at registration (name, email, phone).
  Future<Map<String, dynamic>?> getProfile() async {
    final user = currentUser;
    if (user == null) return null;
    final doc = await _db.collection('users').doc(user.uid).get();
    return doc.data();
  }

  /// Human-readable message for an auth failure (wrong password, email
  /// already in use, …) — FirebaseAuthException codes are not user text.
  static String messageFor(Object error) {
    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'email-already-in-use':
          return 'This email is already registered. Try logging in.';
        case 'invalid-email':
          return 'That email address looks invalid.';
        case 'weak-password':
          return 'Password is too weak — use at least 6 characters.';
        case 'user-not-found':
        case 'wrong-password':
        case 'invalid-credential':
          return 'Wrong email or password.';
        case 'network-request-failed':
          return 'Network error — check your connection and try again.';
        case 'operation-not-allowed':
          return 'Email/Password sign-in is not enabled in the Firebase console yet.';
        default:
          return error.message ?? 'Authentication failed (${error.code}).';
      }
    }
    return error.toString();
  }
}
