import 'package:flutter/cupertino.dart';

class RoundedAppBarShape extends ContinuousRectangleBorder {
  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    const double curveHeight = 30.0;
    Path path = Path();
    path.lineTo(0, rect.height - curveHeight);
    path.quadraticBezierTo(
      rect.width / 2,
      rect.height + curveHeight,
      rect.width,
      rect.height - curveHeight,
    );
    path.lineTo(rect.width, 0);
    path.close();
    return path;
  }
}