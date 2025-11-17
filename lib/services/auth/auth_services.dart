import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthServices {
  // final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  static final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  static Future<void> initialize() async {
    await _googleSignIn.initialize(
      clientId:
          '956435868620-r4dds8mrljb43b7s0o9b23ueabhgeduk.apps.googleusercontent.com',
      serverClientId:
          '956435868620-3ncqumt45f85fra0duosoepbm5pf3jsa.apps.googleusercontent.com',
    );
  }

  static Future<GoogleSignInAccount?> signIn() async {
    if (!_googleSignIn.supportsAuthenticate()) {
      return null;
    }

    try {
      final GoogleSignInAccount auth = await _googleSignIn.authenticate();
      print(auth);
      return auth;
    } on FirebaseAuthException catch (e) {
      print('Firebase Auth error: ${e.code} - ${e.message}');

      return null;
    } catch (e) {
      print('Google Sign-In error: $e');
      return null;
    }
  }
}
