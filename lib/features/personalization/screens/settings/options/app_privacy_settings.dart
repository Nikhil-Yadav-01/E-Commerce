import 'package:e_commerce/common/widgets/cards/action_card.dart';
import 'package:e_commerce/common/widgets/cards/action_switch_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class AppPrivacySettingsScreen extends StatefulWidget {
  const AppPrivacySettingsScreen({super.key});

  @override
  State<AppPrivacySettingsScreen> createState() => _AppPrivacySettingsScreenState();
}

class _AppPrivacySettingsScreenState extends State<AppPrivacySettingsScreen> {
  bool profileVisibility = true;
  bool activityStatus = false;
  bool dataSharing = false;
  bool twoFactorAuth = true;
  bool locationAccess = false;

  @override
  Widget build(BuildContext context) {
    final isDark = RHelperFunctions.isDarkMode(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('App & Privacy Settings'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(RSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // App Settings Section
            Text('App Settings', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: RSizes.spaceBtwItems),

            ActionSwitchCard(
              icon: isDark ? Iconsax.moon : Iconsax.sun_1,
              title: 'Dark Mode',
              subtitle: isDark ? 'Dark theme enabled' : 'Light theme enabled',
              value: isDark,
              onChanged: (val) => Get.changeThemeMode(val ? ThemeMode.dark : ThemeMode.light),
            ),
            ActionSwitchCard(
              icon: Iconsax.location,
              title: 'Location Access',
              subtitle: 'Allow app to access your location',
              value: locationAccess,
              onChanged: (val) => setState(() => locationAccess = val),
            ),
            RActionCard(
              icon: Iconsax.document_upload,
              title: 'Load Data',
              subtitle: 'Upload data to Cloud Firestore',
            ),
            const SizedBox(height: RSizes.spaceBtwSections),

            // Privacy Settings Section
            Text('Privacy Settings', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: RSizes.spaceBtwItems),
            ActionSwitchCard(
              icon: Iconsax.eye,
              title: 'Profile Visibility',
              subtitle: 'Make your profile visible to others',
              value: profileVisibility,
              onChanged: (val) => setState(() => profileVisibility = val),
            ),
            ActionSwitchCard(
              icon: Iconsax.activity,
              title: 'Activity Status',
              subtitle: 'Show when you\'re active',
              value: activityStatus,
              onChanged: (val) => setState(() => activityStatus = val),
            ),
            ActionSwitchCard(
              icon: Iconsax.share,
              title: 'Data Sharing',
              subtitle: 'Share data with partners',
              value: dataSharing,
              onChanged: (val) => setState(() => dataSharing = val),
            ),
            const SizedBox(height: RSizes.spaceBtwSections),

            // Security Section
            Text('Security', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: RSizes.spaceBtwItems),
            ActionSwitchCard(
              icon: Iconsax.shield_tick,
              title: 'Two-Factor Authentication',
              subtitle: 'Add extra security to your account',
              value: twoFactorAuth,
              onChanged: (val) => setState(() => twoFactorAuth = val),
            ),
            RActionCard(
              icon: Iconsax.link,
              title: 'Connected Accounts',
              subtitle: 'Manage linked social accounts',
            ),
            RActionCard(
              icon: Iconsax.document_text,
              title: 'Download My Data',
              subtitle: 'Request a copy of your data',
            ),
            RActionCard(
              icon: Iconsax.trash,
              title: 'Delete Account',
              subtitle: 'Permanently delete your account',
              isDestructive: true,
            ),
          ],
        ),
      ),
    );
  }
}