import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthServiceGoogle {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final Random _random = Random();

  Future<UserCredential?> signInWithGoogle() async {
    // A null account means the user cancelled the picker.
    final GoogleSignInAccount? googleUser = await GoogleSignIn(
      serverClientId:
          '400556879718-1v1en3aap3njmr4h4dkmdt7e7cv6rn00.apps.googleusercontent.com',
    ).signIn();
    if (googleUser == null) return null;

    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final UserCredential result =
        await _auth.signInWithCredential(credential);
    final User? user = result.user;
    if (user == null) {
      throw FirebaseAuthException(
        code: 'user-not-found',
        message: 'تعذر الحصول على بيانات الحساب.',
      );
    }

    final DocumentReference<Map<String, dynamic>> userRef =
        _firestore.collection('user').doc(user.uid);
    final DocumentSnapshot<Map<String, dynamic>> userSnapshot =
        await userRef.get();

    if (!userSnapshot.exists) {
      String id = '';
      for (int i = 0; i < 8; i++) {
        id += _random.nextInt(10).toString();
      }
      await userRef.set({
        'name': user.displayName ?? 'New User',
        'email': user.email ?? '',
        'gender': 'male',
        'bio': 'Hi,I Use Hayaa',
        'photo': user.photoURL ?? '',
        'seen': 'online',
        'devicetoken': '',
        'country': 'US',
        'lang': 'en',
        'coin': '250',
        'vip': '0',
        'level': '0',
        'level2': '0',
        'birthdate': '',
        'phonenumber': '',
        'type': 'normal',
        'doc': user.uid,
        'id': id,
        'exp': '0',
        'exp2': '0',
        'daimond': '0',
        'myagent': '',
        'mybubble': '',
        'mycar': '',
        'myframe': '',
        'myfamily': '',
      });
    } else {
      await userRef.set({'seen': 'online'}, SetOptions(merge: true));
    }

    return result;
  }
}
