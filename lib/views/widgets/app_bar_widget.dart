import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool showBackButton;
  final List<Widget>? actions;
  final Widget? leading;
  final double? leadingWidth;
  final double elevation;
  final Color backgroundColor;

  const AppBarWidget({
    super.key,
    this.title,
    this.showBackButton = false,
    this.actions,
    this.leading,
    this.leadingWidth,
    this.elevation = 0,
    this.backgroundColor = Colors.transparent,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: title != null
          ? Text(
              title!,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            )
          : null,
      centerTitle: true,
      elevation: elevation,
      backgroundColor: backgroundColor,
      leadingWidth: leadingWidth,
      leading: leading ?? (showBackButton
          ? Padding(
            padding: const EdgeInsets.all(8.0),
            child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    boxShadow: AppColors.cardShadow,
                  ),
                  child: const Icon(Icons.arrow_back_ios_new, size: 18, color: AppColors.textPrimary),
                ),
              ),
          )
          : null),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
