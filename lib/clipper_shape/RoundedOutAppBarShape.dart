import 'package:flutter/cupertino.dart';

class RoundedOutAppBarShape extends ContinuousRectangleBorder {
  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    Path path = Path();
    path.lineTo(0, rect.height);
    path.quadraticBezierTo(
      rect.width / 2,
      rect.height - 70,
      rect.width,
      rect.height,
    );
    path.lineTo(rect.width, 0);
    path.close();
    return path;
  }
}
