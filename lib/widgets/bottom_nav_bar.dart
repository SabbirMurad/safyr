import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:safyr/widgets/custom_glass_wrapper.dart';

import '../theme/app_colors.dart';

/// Floating pill-shaped bottom navigation bar with a raised center action.
class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const _icons = [
    'assets/icons/home.svg',
    'assets/icons/discover.svg',
    'assets/icons/add-circle.svg',
    'assets/icons/hanger.svg',
    'assets/icons/profile.svg',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: CustomGlassWrapper(
        width: double.infinity,
        borderRadius: Radius.circular(72.r),
        child: Container(
          height: 68,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(72.r),
            boxShadow: [
              BoxShadow(
                color: AppColors.navy.withValues(alpha: 0.15),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(_icons.length, (index) {
              final isCenter = index == 2;
              final isActive = index == currentIndex;

              return _NavButton(
                icon: _icons[index],
                background: isActive ? AppColors.white : null,
                iconColor: AppColors.navy,
                width: 64.w,
                height: 44.w,
                onTap: () => onTap(index),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final String icon;
  final Color? background;
  final Color iconColor;
  final double width;
  final double height;
  final VoidCallback onTap;

  const _NavButton({
    required this.icon,
    required this.background,
    required this.iconColor,
    required this.width,
    required this.height,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(32.r),
        ),
        child: Center(
          child: SvgPicture.asset(
            icon,
            colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
            width: 22.w,
            height: 22.w,
          ),
        ),
      ),
    );
  }
}
