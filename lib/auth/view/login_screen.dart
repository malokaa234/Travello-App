import 'package:flutter/material.dart';
import 'package:travello2/auth/widgets/material_button_widget.dart';
import 'package:travello2/auth/widgets/navigator_type_auth_widget.dart';
import 'package:travello2/auth/widgets/text_form_field_widget.dart';
import 'package:travello2/constants/colors.dart';
import 'package:travello2/utils/validation.dart';

class LoginScreen extends StatefulWidget {
  static const String routename = '/login_screen';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

bool isChecked = false;

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BackgroundColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Image.asset(
              "assets/images/splash-image.png",
              height: 200,
              width: 152,
            ),
            const Text(
              "Welcome back",
              style: TextStyle(fontSize: 36, fontWeight: FontWeight.w800),
            ),
            const Text(
              "Sign in to access your account",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 80),

            Form(
              key: formKey,
              child: Column(
                children: [
                  TextFormFieldWidget(
                    controller: emailController,
                    hintText: "Enter your email",
                    pathImage: "assets/icons/profile.png",
                    validator: (text) {
                      return Validator.validateEmail(text);
                    },
                    helperText: '',
                  ),
                  const SizedBox(height: 12),
                  TextFormFieldWidget(
                    hintText: "Enter your password",
                    pathImage: "assets/icons/eye-off.png",
                    controller: passwordController,
                    validator: (text) {
                      return Validator.validatePassword(text);
                    },
                    helperText: '',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),
            Row(
              children: [
                Checkbox(
                  value: isChecked,
                  onChanged: (value) {
                    setState(() {
                      isChecked = value!;
                    });
                  },
                  activeColor: Colors.red,
                  checkColor: Colors.white,
                ),
                Text(
                  'Remember me',
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w400,
                    color: TextColor,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'Forgot password?',
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w400,
                      color: PrimaryColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 107),
            MaterialButtonWidget(
              text: 'Next',
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Navigator.pushNamed(context, '/home_screen');
                }
              },
            ),
            const SizedBox(height: 15),
            NavigatorTypeAuthWidget(
              text: "New member?",
              subtext: "Register now",
              onPressed: () {
                Navigator.pushNamed(context, '/register_screen');
              },
            ),
          ],
        ),
      ),
    );
  }
}
