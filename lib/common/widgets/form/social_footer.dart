// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../../utils/constants/colors.dart';
// import '../../../utils/constants/images.dart';
// import '../../../utils/constants/sizes.dart';
// import '../../../utils/constants/texts.dart';
// import '../buttons/clickable_richtext_widget.dart';
// import '../buttons/primary_button.dart';
// import '../buttons/social_button.dart';
//
// class SocialFooter extends StatelessWidget {
//   const SocialFooter({super.key, this.text1 = RTexts.tDontHaveAnAccount, this.text2 = RTexts.tSignup, required this.onPressed});
//
//   final String text1, text2;
//   final VoidCallback onPressed;
//
//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(SignInController());
//     return Container(
//       padding: const EdgeInsets.only(top: RSizes.defaultSpace * 1.5, bottom: RSizes.defaultSpace),
//       child: Column(
//         children: [
//           Obx(
//             () => PrimaryButton(
//               isLoading: controller.isLoading.value ? true : false,
//               text: '${RTexts.tConnectWith.tr} ${RTexts.tPhoneNumber.tr}',
//               onPressed:
//                   controller.isGoogleLoading.value || controller.isLoading.value
//                       ? () {}
//                       : controller.isFacebookLoading.value
//                       ? () {}
//                       // : () => controller.facebookSignIn(),
//                       : () => Get.to(() => const PhoneNumberScreen()),
//             ),
//           ),
//           const SizedBox(height: 10),
//           Obx(
//             () => RSocialButton(
//               image: RImages.tGoogleLogo,
//               background: RTexts.googleBackgroundColor,
//               foreground: RTexts.googleForegroundColor,
//               text: '${RTexts.tConnectWith.tr} ${RTexts.tGoogle.tr}',
//               isLoading: controller.isGoogleLoading.value ? true : false,
//               onPressed:
//                   controller.isFacebookLoading.value || controller.isLoading.value
//                       ? () {}
//                       : controller.isGoogleLoading.value
//                       ? () {}
//                       : () => controller.googleSignIn(),
//             ),
//           ),
//           const SizedBox(height: RSizes.defaultSpace * 2),
//           ClickableRichTextWidget(text1: text1.tr, text2: text2.tr, onPressed: onPressed),
//         ],
//       ),
//     );
//   }
// }
