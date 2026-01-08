import 'package:flutter/material.dart';

import '../theme/app_dimensions.dart';

Future<T?> showCustomDialog<T>({
  required BuildContext context,
  required String title,
  required Widget content,
  List<Widget>? actions,
  bool isDismissible = true,
}) {
  return showDialog<T>(
    context: context,
    barrierDismissible: isDismissible,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: content,
      actions: actions,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
      ),
    ),
  );
}

Future<bool?> showConfirmDialog({
  required BuildContext context,
  required String title,
  required String message,
  String confirmText = 'Yes',
  String cancelText = 'No',
  bool isDestructive = false,
}) {
  return showCustomDialog<bool>(
    context: context,
    title: title,
    content: Text(message),
    isDismissible: true,
    actions: <Widget>[
      TextButton(
        onPressed: () => Navigator.of(context).pop(false),
        child: Text(cancelText),
      ),
      ElevatedButton(
        style: isDestructive
            ? ElevatedButton.styleFrom(backgroundColor: Colors.red)
            : null,
        onPressed: () => Navigator.of(context).pop(true),
        child: Text(confirmText),
      ),
    ],
  );
}

Future<void> showLoadingDialog(BuildContext context, {String? message}) {
  return showDialog<void>(
    barrierDismissible: false,
    context: context,
    builder: (context) => AlertDialog(
      content: Row(
        children: <Widget>[
          const CircularProgressIndicator(),
          const SizedBox(width: AppDimensions.spacing16),
          Expanded(child: Text(message ?? 'Loading...')),
        ],
      ),
    ),
  );
}
