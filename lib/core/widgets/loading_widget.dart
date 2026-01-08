import 'package:flutter/material.dart';

import '../theme/app_dimensions.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({
    super.key,
    this.message,
    this.size = LoadingSize.medium,
    this.color,
  });

  final String? message;
  final LoadingSize size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final spinnerSize = switch (size) {
      LoadingSize.small => 20.0,
      LoadingSize.medium => 32.0,
      LoadingSize.large => 48.0,
    };
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        SizedBox(
          width: spinnerSize,
          height: spinnerSize,
          child: CircularProgressIndicator(strokeWidth: 3, color: color),
        ),
        if (message != null) ...<Widget>[
          const SizedBox(height: AppDimensions.spacing12),
          Text(message!, textAlign: TextAlign.center),
        ],
      ],
    );
  }
}

enum LoadingSize { small, medium, large }

class ShimmerLoading extends StatelessWidget {
  const ShimmerLoading({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return child; // Placeholder shimmer; integrate real shimmer if added.
  }
}

class ShimmerListTile extends StatelessWidget {
  const ShimmerListTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const <Widget>[
        ListTile(
          leading: CircleAvatar(backgroundColor: Colors.black12),
          title: SizedBox(
            height: 16,
            width: 120,
            child: DecoratedBox(
              decoration: BoxDecoration(color: Colors.black12),
            ),
          ),
          subtitle: SizedBox(
            height: 12,
            width: 200,
            child: DecoratedBox(
              decoration: BoxDecoration(color: Colors.black12),
            ),
          ),
        ),
        Divider(height: 1),
      ],
    );
  }
}

class ShimmerCard extends StatelessWidget {
  const ShimmerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: SizedBox(
        height: 120,
        child: DecoratedBox(decoration: BoxDecoration(color: Colors.black12)),
      ),
    );
  }
}

class ShimmerText extends StatelessWidget {
  const ShimmerText({super.key, this.width = 100});

  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: 14,
      child: const DecoratedBox(
        decoration: BoxDecoration(color: Colors.black12),
      ),
    );
  }
}
