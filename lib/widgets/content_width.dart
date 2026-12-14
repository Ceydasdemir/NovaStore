import 'package:flutter/material.dart';

// Keeps page content at a comfortable width on wide screens (browser, tablet).
// On a phone it simply fills the screen.
class ContentWidth extends StatelessWidget {
  const ContentWidth({
    super.key,
    required this.child,
    this.maxWidth = 1000,
    this.shrinkHeight = false,
  });

  final Widget child;
  final double maxWidth;

  // Use true for bottom bars, so the bar is only as tall as its content.
  final bool shrinkHeight;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      heightFactor: shrinkHeight ? 1 : null,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
