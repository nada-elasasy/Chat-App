import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:scholar_chat/helper/auth_error.dart';
import 'package:scholar_chat/helper/show_snack_par.dart';
import 'package:scholar_chat/helper/validators.dart';
import 'package:scholar_chat/screens/chat_page.dart';
import 'package:scholar_chat/screens/register_page.dart';
import 'package:scholar_chat/widgets/custom_button.dart';
import 'package:scholar_chat/widgets/custom_text_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  static String id = 'loginpage';

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isLoading = false;

  GlobalKey<FormState> formKey = GlobalKey();
  String? email;
  String? password;

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        backgroundColor: Color(0xff2B475E),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Form(
            key: formKey,
            child: ListView(children: [
              SizedBox(
                height: 75,
              ),
              Image.asset(
                'assets/images/scholar.png',
                height: 100,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Scholar Chat',
                    style: TextStyle(
                      fontSize: 32,
                      color: Colors.white,
                      fontFamily: 'Pacifico',
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 75,
              ),
              Row(
                children: [
                  Text(
                    'LOGIN',
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              CustomFormField(
                  onChanged: (data) {
                    email = data;
                  },
                  validator: validateEmail,
                  hintText: 'Enter your email'),
              SizedBox(
                height: 10,
              ),
              CustomFormField(
                  isPassword: true,
                  validator: (v) => validatePassword(v),
                  onChanged: (data) {
                    password = data;
                  },
                  hintText: 'Enter your password'),
              SizedBox(
                height: 20,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: resetPassword,
                  child: const Text(
                    'Forgot password?',
                    style: TextStyle(color: Color(0xffc7ede6)),
                  ),
                ),
              ),
              CustomButton(
                onTap: () async {
                  if (formKey.currentState!.validate()) {
                    isLoading = true;
                    setState(() {});
                    try {
                      await loginUser();
                      if (!context.mounted) return;
                      Navigator.pushNamedAndRemoveUntil(
                          context, ChatPage.id, (route) => false);
                    } on FirebaseAuthException catch (e) {
                      if (!context.mounted) return;
                      showSnackBar(context, authErrorMessage(e.code));
                    } catch (_) {
                      if (!context.mounted) return;
                      showSnackBar(context, authErrorMessage(''));
                    }
                    if (mounted) setState(() => isLoading = false);
                  } else {
                    showSnackBar(context, 'Please check your email and password.');
                  }
                },
                text: 'Login',
              ),
              SizedBox(
                height: 10,
              ),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text(
                  'Don\'t have an account ? ',
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, RegisterPage.id);
                  },
                  child: Text(
                    ' Sign Up',
                    style: TextStyle(color: Color(0xffc7ede6)),
                  ),
                ),
              ]),
            ]),
          ),
        ),
      ),
    );
  }

  Future<void> resetPassword() async {
    final address = email?.trim() ?? '';
    if (validateEmail(address) != null) {
      showSnackBar(context, 'Enter your email first.');
      return;
    }
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: address);
      if (!mounted) return;
      showSnackBar(
          context, 'If an account exists, a reset link was sent to it.');
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      showSnackBar(context, authErrorMessage(e.code));
    } catch (_) {
      if (!mounted) return;
      showSnackBar(context, authErrorMessage(''));
    }
  }

  Future<void> loginUser() async {
    await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email!.trim(), password: password!);
  }
}
