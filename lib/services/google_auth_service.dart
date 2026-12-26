import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  static final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  static final Future<void> _initialization = _googleSignIn.initialize(
    serverClientId:
        '102962123894-49i7kkrv5ou57fpj43bd10i8tjqmpeg0.apps.googleusercontent.com',
  );

  Future<UserCredential?> signInWithGoogle() async {
    try {
      await _initialization;

      // Memulai proses login Google
      final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();

      // Mengambil token autentikasi
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      // Membuat credential Firebase
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      // Login ke Firebase
      return await _auth.signInWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      print('Firebase Auth Error: ${e.message}');
      rethrow;
    } catch (e) {
      print('Google Sign In Error: $e');
      rethrow;
    }
  }

  // Logout
  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }
}
