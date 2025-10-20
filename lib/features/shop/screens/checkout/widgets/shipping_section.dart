import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'checkout_section_container.dart';

class ShippingSection extends StatelessWidget {
  final String customerName;
  final String phoneNumber;
  final VoidCallback? onChangeAddress;
  final bool isSmallScreen;

  const ShippingSection({
    super.key,
    required this.customerName,
    required this.phoneNumber,
    this.onChangeAddress,
    this.isSmallScreen = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return CheckoutSectionContainer(
      isSmallScreen: isSmallScreen,
      icon: Iconsax.location,
      color: Colors.teal,
      title: 'Shipping Address',
      gradient: const LinearGradient(
        colors: [Colors.teal, Colors.green],
      ),
      container: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.teal.withValues(alpha: 0.1),
              Colors.green.withValues(alpha: 0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.teal.withValues(alpha: 0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Nikhil Yadav',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Iconsax.call,
                  size: 16,
                  color: isDark ? Colors.grey[400] : Colors.grey[600],
                ),
                const SizedBox(width: 8),
                Text(
                  '+92 317 8059 525',
                  style: TextStyle(
                    fontSize: 14,
                    color: isDark ? Colors.grey[400] : Colors.grey[600],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

