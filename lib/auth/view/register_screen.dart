import 'package:flutter/material.dart';
import 'package:travello2/auth/widgets/material_button_widget.dart';
import 'package:travello2/auth/widgets/navigator_type_auth_widget.dart';
import 'package:travello2/auth/widgets/text_form_field_widget.dart';
import 'package:travello2/constants/colors.dart';
import 'package:travello2/utils/validation.dart';

class RegisterScreen extends StatefulWidget {
  static const String routename = '/register_screen';
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

bool isChecked = false;

class _RegisterScreenState extends State<RegisterScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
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
              "Get Started",
              style: TextStyle(fontSize: 36, fontWeight: FontWeight.w800),
            ),
            const Text(
              "by creating a free account.",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 45),
            Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormFieldWidget(
                    controller: nameController,
                    hintText: "Full name",
                    pathImage: "assets/icons/profile.png",
                    validator: (text) => Validator.validateName(text),
                    helperText: '',
                  ),
                  const SizedBox(height: 12),
                  TextFormFieldWidget(
                    controller: emailController,
                    hintText: "Valid email",
                    pathImage: "assets/icons/email.png",
                    validator: (text) => Validator.validateEmail(text),
                    helperText: '',
                  ),
                  const SizedBox(height: 12),
                  TextFormFieldWidget(
                    controller: phoneController,
                    hintText: "Phone number",
                    pathImage: "assets/icons/phone_icon.png",
                    validator: (text) => Validator.validatePhoneNumber(text),
                    helperText: '',
                  ),
                  const SizedBox(height: 12),
                  TextFormFieldWidget(
                    controller: passwordController,
                    hintText: "Strong password",
                    pathImage: "assets/icons/eye_icon.png",
                    validator: (text) => Validator.validatePassword(text),
                    helperText: '',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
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
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 9,
                        fontWeight: FontWeight.w400,
                      ),
                      children: [
                        const TextSpan(
                          text: 'By checking the box you agree to our ',
                        ),
                        TextSpan(
                          text: 'Terms',
                          style: TextStyle(color: PrimaryColor),
                        ),
                        const TextSpan(text: ' and '),
                        TextSpan(
                          text: 'Conditions',
                          style: TextStyle(color: PrimaryColor),
                        ),
                      ],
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
                  if (!isChecked) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please agree to Terms & Conditions"),
                      ),
                    );
                    return;
                  }
                  Navigator.pushNamed(context, '/home_screen');
                }
              },
            ),
            const SizedBox(height: 15),
            NavigatorTypeAuthWidget(
              text: "Already a member?",
              subtext: "Login in",
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
