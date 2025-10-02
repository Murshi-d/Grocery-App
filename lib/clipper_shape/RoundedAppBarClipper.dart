import 'package:flutter/cupertino.dart';

class RoundedAppBarClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    const double curveHeight = 30.0;
    Path path = Path();
    path.lineTo(0, size.height - curveHeight);
    path.quadraticBezierTo(
      size.width / 2,
      size.height + curveHeight,
      size.width,
      size.height - curveHeight,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
