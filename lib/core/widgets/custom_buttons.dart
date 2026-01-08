import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_dimensions.dart';

enum ButtonSize { small, medium, large }

double _heightFor(ButtonSize size) {
  switch (size) {
    case ButtonSize.small:
      return AppDimensions.buttonHeightSmall;
    case ButtonSize.medium:
      return AppDimensions.buttonHeightMedium;
    case ButtonSize.large:
      return AppDimensions.buttonHeightLarge;
  }
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
    this.size = ButtonSize.medium,
    this.fullWidth = true,
  });

  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;
  final ButtonSize size;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: fullWidth ? double.infinity : null,
      height: _heightFor(size),
      child: ElevatedButton(
        onPressed: isLoading
            ? null
            : () {
                HapticFeedback.selectionClick();
                onPressed?.call();
              },
        child: _ButtonChild(text: text, icon: icon, isLoading: isLoading),
      ),
    );
  }
}

class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
    this.size = ButtonSize.medium,
    this.fullWidth = true,
  });

  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;
  final ButtonSize size;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: fullWidth ? double.infinity : null,
      height: _heightFor(size),
      child: OutlinedButton(
        onPressed: isLoading
            ? null
            : () {
                HapticFeedback.selectionClick();
                onPressed?.call();
              },
        child: _ButtonChild(text: text, icon: icon, isLoading: isLoading),
      ),
    );
  }
}

class CustomTextButton extends StatelessWidget {
  const CustomTextButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.color,
  });

  final String text;
  final VoidCallback? onPressed;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: color != null
          ? TextButton.styleFrom(foregroundColor: color)
          : null,
      child: Text(text),
    );
  }
}

class IconTextButton extends StatelessWidget {
  const IconTextButton({
    super.key,
    required this.text,
    required this.icon,
    required this.onPressed,
    this.iconOnRight = false,
    this.isLoading = false,
  });

  final String text;
  final IconData icon;
  final VoidCallback? onPressed;
  final bool iconOnRight;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final content = _ButtonChild(
      text: text,
      icon: icon,
      isLoading: isLoading,
      iconOnRight: iconOnRight,
    );
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      child: content,
    );
  }
}

class _ButtonChild extends StatelessWidget {
  const _ButtonChild({
    required this.text,
    this.icon,
    required this.isLoading,
    this.iconOnRight = false,
  });

  final String text;
  final IconData? icon;
  final bool isLoading;
  final bool iconOnRight;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[];
    if (!isLoading && icon != null && !iconOnRight) {
      children.add(Icon(icon, size: AppDimensions.iconMedium));
      children.add(const SizedBox(width: AppDimensions.spacing8));
    }
    children.add(
      isLoading
          ? const SizedBox(
              width: AppDimensions.iconMedium,
              height: AppDimensions.iconMedium,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Text(text),
    );
    if (!isLoading && icon != null && iconOnRight) {
      children.add(const SizedBox(width: AppDimensions.spacing8));
      children.add(Icon(icon, size: AppDimensions.iconMedium));
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: children,
    );
  }
}
