import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/material.dart';

class LogInWithGoogleImplement {
  Future<void> signInWithGoogle(BuildContext context) async {
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn(
          clientId:
              ' 162395769112-dn8a40gglrucstlcvtv64a7c7gk6l48b.apps.googleusercontent.com');

      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      if (googleUser == null) {
        log(" تم إلغاء تسجيل الدخول.");
        return;
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      UserCredential userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);

      if (userCredential.user != null) {
        log(" تسجيل الدخول ناجح: ${userCredential.user!.email}");
        if (context.mounted) {
        } else {
          log('context expired in sign with google');
        }
      }
    } catch (e) {
      log(" حدث خطأ أثناء تسجيل الدخول باستخدام Google: ${e.toString()}");
    }
  }
}
//clientId:
             // '162395769112-fvblpfi24fnjcm1phus5spq3ajr1l9op.apps.googleusercontent.com'