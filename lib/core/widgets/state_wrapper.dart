import 'package:flutter/material.dart';

import 'error_widget.dart';
import 'loading_widget.dart';

/// Simple wrapper to handle loading/error/empty/success states.
class StateWrapper extends StatelessWidget {
  const StateWrapper({
    super.key,
    required this.isLoading,
    required this.hasError,
    required this.child,
    this.errorMessage,
    this.onRetry,
    this.isEmpty = false,
    this.emptyTitle = 'Nothing here yet',
    this.emptySubtitle = 'Please try again later.',
    this.emptyAction,
  });

  final bool isLoading;
  final bool hasError;
  final Widget child;
  final String? errorMessage;
  final VoidCallback? onRetry;
  final bool isEmpty;
  final String emptyTitle;
  final String emptySubtitle;
  final Widget? emptyAction;

  @override
  Widget build(BuildContext context) {
    if (isLoading) return const Center(child: LoadingWidget());
    if (hasError) {
      return ErrorDisplayWidget(
        message: errorMessage ?? 'Something went wrong',
        onRetry: onRetry,
      );
    }
    if (isEmpty) {
      return EmptyStateWidget(
        title: emptyTitle,
        subtitle: emptySubtitle,
        action: emptyAction,
      );
    }
    return child;
  }
}
