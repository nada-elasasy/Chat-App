import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:scholar_chat/constants.dart';
import 'package:scholar_chat/helper/auth_error.dart';
import 'package:scholar_chat/helper/show_snack_par.dart';
import 'package:scholar_chat/helper/validators.dart';
import 'package:scholar_chat/screens/chat_page.dart';
import 'package:scholar_chat/widgets/custom_button.dart';
import 'package:scholar_chat/widgets/custom_text_field.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  static String id = 'registerpage';

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  String? name;
  String? email;
  String? password;
  bool isLoading = false;

  GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
          backgroundColor: kPrimaryColor,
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
                Text(
                  'Scholar Chat',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 32,
                    color: Colors.white,
                    fontFamily: 'Pacifico',
                  ),
                ),
                SizedBox(
                  height: 75,
                ),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        'REGISTER',
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                CustomFormField(
                    keyboardType: TextInputType.name,
                    validator: (v) {
                      final n = v?.trim() ?? '';
                      return n.isEmpty || n.length > 30
                          ? 'Enter a name (up to 30 characters)'
                          : null;
                    },
                    onChanged: (data) {
                      name = data;
                    },
                    hintText: 'Enter your name'),
                SizedBox(
                  height: 10,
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
                  validator: (v) => validatePassword(v, minLength: 6),
                    onChanged: (data) {
                      password = data;
                    },
                    hintText: 'Enter your password'),
                SizedBox(
                  height: 20,
                ),
                CustomButton(
                    text: 'REGISTER',
                    onTap: () async {
                      if (formKey.currentState!.validate()) {
                        isLoading = true;
                        setState(() {});
                        try {
                          await registerUser();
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
                        showSnackBar(context, 'Please check the fields.');
                      }
                    }),
                SizedBox(
                  height: 10,
                ),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text(
                    'Already have an account ? ',
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Text(
                      ' Login',
                      style: TextStyle(color: Color(0xffc7ede6)),
                    ),
                  ),
                ]),
              ]),
            ),
          )),
    );
  }

  Future<void> registerUser() async {
    final credential =
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email!.trim(),
      password: password!,
    );
    await credential.user?.updateDisplayName(name!.trim());
  }
}
