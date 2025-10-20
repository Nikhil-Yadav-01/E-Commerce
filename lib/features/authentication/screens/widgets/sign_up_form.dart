import 'package:e_commerce/features/authentication/screens/widgets/social_auth_button.dart';
import 'package:e_commerce/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../common/widgets/buttons/form_button.dart';
import '../../../../common/widgets/texts/text_field.dart';
import '../../../../utils/constants/images.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/validators/validation.dart';
import '../../controllers/signup/sign_up_controller.dart';
import 'or_sign.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignUpController());

    return Form(
      key: controller.signUpFormKey,
      child: Column(
        children: [
          // First Name & Last Name
          Row(
            children: [
              Expanded(
                child: RTextField(
                  controller: controller.firstName,
                  validator: (value) => RValidator.validateFirstName(value),
                  prefixIcon: Iconsax.user,
                  hintText: "First Name",
                  
                ),
              ),
              const SizedBox(width: RSizes.spaceBtwItems / 2),
              Expanded(
                child: RTextField(
                  controller: controller.lastName,
                  validator: (value) => RValidator.validateLastName(value),
                  prefixIcon: Iconsax.user,
                  hintText: "Last Name",
                  
                ),
              ),
            ],
          ),
          const SizedBox(height: RSizes.spaceBtwItems),

          // Username
          RTextField(
            controller: controller.username,
            validator: (value) => RValidator.validateUsername(value),
            prefixIcon: Iconsax.user_edit,
            hintText: "Username",
            
          ),
          const SizedBox(height: RSizes.spaceBtwItems),

          // Email
          RTextField(
            controller: controller.email,
            validator: (value) => RValidator.validateEmail(value),
            prefixIcon: Icons.email_outlined,
            hintText: "E-Mail",
            
          ),
          const SizedBox(height: RSizes.spaceBtwItems),

          // Phone Number
          RTextField(
            controller: controller.phoneNumber,
            validator: (value) => RValidator.validatePhoneNumber(value),
            prefixIcon: Iconsax.call,
            hintText: "Phone Number",
            
          ),
          const SizedBox(height: RSizes.spaceBtwItems),

          // Password
          RTextField(
            controller: controller.password,
            validator: (value) => RValidator.validatePassword(value),
            prefixIcon: Iconsax.password_check,
            hintText: "Password",
            isPassword: true,
            
          ),
          const SizedBox(height: RSizes.spaceBtwItems),

          // Terms & Conditions Checkbox
          TermsConditionsCheckbox(controller: controller),
          const SizedBox(height: RSizes.spaceBtwSections),

          // Create Account Button
          RFormButton(
            text: "Create Account",
            onPressed: () => controller.signUp(),
          ),
          const SizedBox(height: RSizes.spaceBtwSections),

          // Or Sign Up with
          OrSign(title: "or Sign Up With"),
          const SizedBox(height: RSizes.spaceBtwSections),

          // Social Login Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SocialAuthButton(image: RImages.google),
              const SizedBox(width: RSizes.spaceBtwItems),
              SocialAuthButton(image: RImages.facebook,),
            ],
          ),
        ],
      ),
    );
  }
}

class TermsConditionsCheckbox extends StatelessWidget {
  const TermsConditionsCheckbox({
    super.key,
    required this.controller,
  });

  final SignUpController controller;

  @override
  Widget build(BuildContext context) {
    final bool isDark = RHelperFunctions.isDarkMode(context);
    return Obx(
      () => Row(
        children: [
          Checkbox(
            value: controller.privacyPolicy.value,
            onChanged: (value) => controller.privacyPolicy.value =
                !controller.privacyPolicy.value,
          ),
          const SizedBox(width: RSizes.spaceBtwItems / 2),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: "I agree to ",
                    style: TextStyle(
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                      fontSize: 14,
                    ),
                  ),
                  TextSpan(
                    text: "Privacy Policy",
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 14,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  TextSpan(
                    text: " and ",
                    style: TextStyle(
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                      fontSize: 14,
                    ),
                  ),
                  TextSpan(
                    text: "Terms of use",
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 14,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
