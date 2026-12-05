import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grahmitracus/core/responsive/responsive.dart';

/// Unified rounded Android-style back button used across all screens.
class AppBackButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const AppBackButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(8.r),
      child: InkWell(
        onTap: () {
          HapticFeedback.lightImpact();
          if (onPressed != null) {
            onPressed!();
          } else {
            Navigator.maybePop(context);
          }
        },
        borderRadius: BorderRadius.circular(12.r),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: const Icon(
            Icons.arrow_back_rounded,
            color: Color(0xFF0F172A),
            size: 18,
          ),
        ),
      ),
    );
  }
}
