import 'package:e_commerce/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class CheckoutSectionContainer extends StatelessWidget {
  const CheckoutSectionContainer({
    super.key,
    required this.isSmallScreen,
    required this.icon,
    required this.color,
    required this.title,
    required this.container,
    this.gradient,
    this.onPressed,
  });

  final bool isSmallScreen;
  final IconData icon;
  final Color color;
  final String title;
  final Gradient? gradient;
  final Container container;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final bool isDark = RHelperFunctions.isDarkMode(context);

    return Container(
      margin: EdgeInsets.all(isSmallScreen ? 12 : 20),
      padding: EdgeInsets.all(isSmallScreen ? 16 : 20),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[850] : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(icon, color: color, size: 24),
                  SizedBox(width: isSmallScreen ? 4 : 12),
                  Text(
                    title,
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge!.apply(color: color),
                  ),
                ],
              ),
              GestureDetector(
                onTap: onPressed,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isSmallScreen ? 8 : 16,
                    vertical: isSmallScreen ? 4 : 8,
                  ),
                  decoration: BoxDecoration(
                    gradient: gradient,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Change',
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium!.apply(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          container,
        ],
      ),
    );
  }
}
