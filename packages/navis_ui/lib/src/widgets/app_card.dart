import 'package:material_ui/material_ui.dart';

class AppCard extends StatelessWidget {
  const new({
    super.key,
    this.color,
    this.margin,
    this.contentPadding = const EdgeInsets.all(4),
    this.clipBehavior,
    this.elevation = 6,
    required this.child,
  });

  final Color? color;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry contentPadding;
  final Clip? clipBehavior;
  final double elevation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      clipBehavior: clipBehavior ?? .hardEdge,
      elevation: elevation,
      margin: margin,
      child: Padding(
        padding: contentPadding,
        child: child,
      ),
    );
  }
}
