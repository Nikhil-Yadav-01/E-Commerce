import 'package:e_commerce/features/authentication/screens/password_config/forget_password.dart';
import 'package:e_commerce/navigation_menu.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../common/widgets/texts/text_field.dart';
import '../../../../common/widgets/buttons/form_button.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/texts.dart';
import '../../../../utils/validators/validation.dart';
import '../sign_up/sign_up.dart';

class SignInForm extends StatefulWidget {
  const SignInForm({
    super.key,
  });

  @override
  State<SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends State<SignInForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _signIn() {
    if (_formKey.currentState!.validate()) {
      Get.to(() => NavigationMenu());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: RSizes.spaceBtwSections,
        ),
        child: Column(
          children: [
            RTextField(
              controller: _emailController,
              validator: (value) => RValidator.validateEmail(value),
              hintText: 'user@example.com',
              prefixIcon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
            ),

            const SizedBox(height: RSizes.spaceBtwItems / 2),

            RTextField(
              controller: _passwordController,
              validator: (value) => RValidator.validateRequired(value, 'Password'),
              hintText: "******",
              prefixIcon: Iconsax.password_check,
              isPassword: true,
            ),
            const SizedBox(height: RSizes.spaceBtwItems),

            // Remember Me & Forgot Password
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Checkbox(
                      value: _rememberMe,
                      onChanged: (value) => setState(() => _rememberMe = value ?? false),
                    ),
                    const Text(RTexts.tRememberMe),
                  ],
                ),

                TextButton(
                  onPressed: () => Get.to(() => const ForgetPasswordScreen()),
                  child: const Text(RTexts.tForgetPassword),
                ),
              ],
            ),
            const SizedBox(height: RSizes.spaceBtwItems),

            // Sign In Button
            RFormButton(
              text: "Sign In",
              onPressed: _signIn,
            ),
            const SizedBox(height: RSizes.spaceBtwItems),

            // Create Account Button
            RFormButton(
              text: "Create Account",
              onPressed: () => Get.to(() => const SignUpScreen()),
              isOutlined: true,
            ),
          ],
        ),
      ),
    );
  }
}

// Custom Painter for the abstract blue background shape
class BackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue.shade600
      ..style = PaintingStyle.fill;

    final path = Path();
    // Start slightly off-screen top right
    path.moveTo(size.width * 0.9, 0);
    // Move to bottom right corner
    path.lineTo(size.width * 0.9, size.height);
    // Create the sharp internal angle
    path.lineTo(size.width * 0.4, size.height * 0.6);
    // Move back towards the top to define the shape
    path.lineTo(size.width * 1.1, size.height * 0.1);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}