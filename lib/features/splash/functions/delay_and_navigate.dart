import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:hayaa_main/features/home/views/home_view.dart';
import '../../auth/choice between registration and login/views/choice_between_registration_and_login_view.dart';

Future<void> delayAndNavigate(BuildContext context) async {
  await Future<void>.delayed(const Duration(seconds: 2));
  if (!context.mounted) return;

  try {
    final auth = FirebaseAuth.instance;
    final credential = auth.currentUser == null
        ? await auth.signInAnonymously()
        : null;
    final user = credential?.user ?? auth.currentUser;
    if (user == null) {
      throw StateError('تعذر إنشاء حساب الضيف.');
    }

    final userRef = FirebaseFirestore.instance.collection('user').doc(user.uid);
    await userRef.set({
      'doc': user.uid,
      'id': user.uid,
      'name': 'ضيف',
      'email': '',
      'gender': '',
      'photo': '',
      'phonenumber': '',
      'devicetoken': '',
      'daimond': '0',
      'vip': '0',
      'bio': 'حساب تجريبي',
      'seen': 'online',
      'lang': 'ar',
      'country': '',
      'type': 'guest',
      'birthdate': '',
      'coin': '0',
      'exp': '0',
      'level': '1',
      'room': '',
    }, SetOptions(merge: true));

    if (!context.mounted) return;
    Navigator.pushReplacementNamed(context, HomeView.id);
  } catch (error) {
    if (!context.mounted) return;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: const Text('تعذر الدخول كضيف'),
        content: Text(
          'تسجيل الضيف يحتاج تفعيل Anonymous Authentication في مشروع Firebase '
          'والسماح بإنشاء ملف مستخدم في Firestore.\n\nالتفاصيل: $error',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.pushReplacementNamed(
                context,
                ChoiceBetweenRegistrationAndLogin.id,
              );
            },
            child: const Text('رجوع'),
          ),
        ],
      ),
    );
  }
}
