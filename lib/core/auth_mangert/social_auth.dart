import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class SocialAuth {
  Future<UserCredential> signInWithGoogle() async {
    try {
      // Initialize GoogleSignIn with Web Client ID
      final GoogleSignIn googleSignIn = GoogleSignIn(
        clientId:
            "162395769112-dn8a40gglrucstlcvtv64a7c7gk6l48b.apps.googleusercontent.com",
      );

      // Trigger the authentication flow
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      // Obtain the auth details from the request
      final GoogleSignInAuthentication? googleAuth =
          await googleUser?.authentication;

      // Create a new credential
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth?.accessToken,
        idToken: googleAuth?.idToken,
      );

      // Once signed in, return the UserCredential
      return await FirebaseAuth.instance.signInWithCredential(credential);
    } catch (e) {
      print('Error signing in with Google: $e');
      throw Exception("Google sign-in failed");
    }
  }

  Future<UserCredential?> signInWithFacebook() async {
    try {
      final LoginResult loginResult = await FacebookAuth.instance.login(
        permissions: ['email', 'public_profile'],
      );

      // ✅ التحقق مما إذا كان تسجيل الدخول ناجحًا
      if (loginResult.status != LoginStatus.success) {
        print("❌ فشل تسجيل الدخول: ${loginResult.message}");
        return null;
      }

      // ✅ التأكد من أن accessToken ليس فارغًا
      final AccessToken? accessToken = loginResult.accessToken;
      if (accessToken == null) {
        throw Exception("❌ فشل في استرجاع رمز الوصول من Facebook");
      }

      // ✅ استخدام tokenString الصحيح
      final OAuthCredential facebookAuthCredential =
          FacebookAuthProvider.credential(accessToken.tokenString);

      // 🔥 تسجيل الدخول إلى Firebase
      return await FirebaseAuth.instance
          .signInWithCredential(facebookAuthCredential);
    } catch (e) {
      print("❌ خطأ في تسجيل الدخول بـ Facebook: $e");
      throw Exception("فشل تسجيل الدخول عبر Facebook");
    }
  }
}
