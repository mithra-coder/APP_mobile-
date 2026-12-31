import 'package:material_ui/material_ui.dart';

/// Reusable warm earthy card with subtle double zari-accent styling.
class HeritageCard extends StatelessWidget {
  const HeritageCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
    this.backgroundColor,
    this.borderColor,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final radius = BorderRadius.circular(20);

    return Material(
      color: backgroundColor ?? colors.surfaceContainerLow,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(
              color: borderColor ?? colors.outline,
              width: 1,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}
