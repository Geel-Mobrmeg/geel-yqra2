// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthService {
  // final FirebaseAuth _auth = FirebaseAuth.instance;
  // final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  // final GoogleSignIn _googleSignIn = GoogleSignIn();

  // Get current user
  // User? get currentUser => _auth.currentUser;

  // Stream of auth changes
  // Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Sign in with email and password
  Future<void> signInWithEmailPassword(String email, String password) async {
    try {
      // await _auth.signInWithEmailAndPassword(
      //   email: email,
      //   password: password,
      // );

      // TODO: Implement Firebase sign-in
      throw UnimplementedError('Firebase sign-in not implemented');
    } catch (e) {
      rethrow;
    }
  }

  // Sign up with email and password
  Future<void> signUpWithEmailPassword(
    String email,
    String password,
    String displayName,
  ) async {
    try {
      // final userCredential = await _auth.createUserWithEmailAndPassword(
      //   email: email,
      //   password: password,
      // );

      // await userCredential.user?.updateDisplayName(displayName);

      // Create user document in Firestore
      // await _firestore.collection('users').doc(userCredential.user!.uid).set({
      //   'email': email,
      //   'displayName': displayName,
      //   'isPremiumUser': false,
      //   'createdAt': FieldValue.serverTimestamp(),
      // });

      // TODO: Implement Firebase sign-up
      throw UnimplementedError('Firebase sign-up not implemented');
    } catch (e) {
      rethrow;
    }
  }

  // Sign in with Google
  Future<void> signInWithGoogle() async {
    try {
      // final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      // if (googleUser == null) return;

      // final GoogleSignInAuthentication googleAuth =
      //     await googleUser.authentication;

      // final credential = GoogleAuthProvider.credential(
      //   accessToken: googleAuth.accessToken,
      //   idToken: googleAuth.idToken,
      // );

      // final userCredential = await _auth.signInWithCredential(credential);

      // Create or update user document
      // final userDoc =
      //     await _firestore.collection('users').doc(userCredential.user!.uid).get();

      // if (!userDoc.exists) {
      //   await _firestore.collection('users').doc(userCredential.user!.uid).set({
      //     'email': userCredential.user!.email,
      //     'displayName': userCredential.user!.displayName,
      //     'photoUrl': userCredential.user!.photoURL,
      //     'isPremiumUser': false,
      //     'createdAt': FieldValue.serverTimestamp(),
      //   });
      // }

      // TODO: Implement Google sign-in
      throw UnimplementedError('Google sign-in not implemented');
    } catch (e) {
      rethrow;
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      // await Future.wait([
      //   _auth.signOut(),
      //   _googleSignIn.signOut(),
      // ]);

      // TODO: Implement sign-out
      throw UnimplementedError('Sign-out not implemented');
    } catch (e) {
      rethrow;
    }
  }

  // Reset password
  Future<void> resetPassword(String email) async {
    try {
      // await _auth.sendPasswordResetEmail(email: email);

      // TODO: Implement password reset
      throw UnimplementedError('Password reset not implemented');
    } catch (e) {
      rethrow;
    }
  }
}
