import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class ResponsiveContainer extends StatelessWidget {
  final Widget child;

  const ResponsiveContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: AppDimensions.maxWidth),
        width: double.infinity,
        child: child,
      ),
    );
  }
}

class ResponsivePadding extends StatelessWidget {
  final Widget child;
  final double? tabletPadding;

  const ResponsivePadding({
    super.key,
    required this.child,
    this.tabletPadding,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;
    final padding = tabletPadding ?? (isTablet ? 48.0 : 16.0);

    return Padding(
      padding: EdgeInsets.all(padding),
      child: child,
    );
  }
}
