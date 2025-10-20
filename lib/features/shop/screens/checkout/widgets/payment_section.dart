import 'package:e_commerce/features/shop/screens/checkout/widgets/checkout_section_container.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class PaymentSection extends StatelessWidget {
  final String selectedPaymentMethod;
  final Map<String, PaymentMethodInfo> paymentMethodsInfo;
  final VoidCallback onChangePayment;
  final bool isSmallScreen;

  const PaymentSection({
    super.key,
    required this.selectedPaymentMethod,
    required this.paymentMethodsInfo,
    required this.onChangePayment,
    this.isSmallScreen = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return CheckoutSectionContainer(
      isSmallScreen: isSmallScreen,
      icon: Iconsax.card,
      color: Colors.purple,
      title: 'Payment Method',
      gradient: LinearGradient(
        colors: [
          Colors.purple,
          Colors.blue,
        ],
      ),
      onPressed: onChangePayment,
      container: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.purple.withValues(alpha: 0.1),
              Colors.blue.withValues(alpha: 0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.purple.withValues(alpha: 0.3),
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: (paymentMethodsInfo[selectedPaymentMethod]?.color ?? Colors.purple).withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                paymentMethodsInfo[selectedPaymentMethod]?.icon ?? '💳',
                style: const TextStyle(fontSize: 20),
              ),
            ),
            const SizedBox(width: 16),
            Text(
              selectedPaymentMethod,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PaymentMethodInfo {
  final String icon;
  final Color color;

  const PaymentMethodInfo({
    required this.icon,
    required this.color,
  });
}