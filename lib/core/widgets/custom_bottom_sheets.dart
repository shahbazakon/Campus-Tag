import 'package:flutter/material.dart';

import '../theme/app_dimensions.dart';

class OptionItem {
  const OptionItem({required this.icon, required this.label});
  final IconData icon;
  final String label;
}

Future<T?> showCustomBottomSheet<T>({
  required BuildContext context,
  required String title,
  required Widget child,
  double? height,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppDimensions.radiusLarge),
      ),
    ),
    builder: (context) {
      return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: AppDimensions.spacing16,
          right: AppDimensions.spacing16,
          top: AppDimensions.spacing12,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: height ?? MediaQuery.of(context).size.height * 0.8,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: AppDimensions.spacing12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: AppDimensions.spacing12),
              Flexible(child: child),
            ],
          ),
        ),
      );
    },
  );
}

Future<void> showOptionsBottomSheet({
  required BuildContext context,
  required String title,
  required List<OptionItem> options,
  required ValueChanged<OptionItem> onOptionSelected,
}) {
  return showCustomBottomSheet<void>(
    context: context,
    title: title,
    child: ListView.separated(
      shrinkWrap: true,
      itemBuilder: (context, index) {
        final option = options[index];
        return ListTile(
          leading: Icon(option.icon),
          title: Text(option.label),
          onTap: () {
            Navigator.of(context).pop();
            onOptionSelected(option);
          },
        );
      },
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemCount: options.length,
    ),
  );
}
