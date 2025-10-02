import 'package:flutter/cupertino.dart';

class RoundedOutTopShape extends ContinuousRectangleBorder {
  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    Path path = Path();
    path.moveTo(0, 35); // Start lower to create the curve at the top
    path.quadraticBezierTo(
      rect.width / 2, 0, // Control point at the middle of the top
      rect.width, 35, // End at the same height as the start point
    );
    path.lineTo(rect.width, rect.height);
    path.lineTo(0, rect.height);
    path.close();
    return path;
  }
}
