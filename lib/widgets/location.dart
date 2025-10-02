
import 'package:empapp/styles/colorsStyle.dart';
import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:google_fonts/google_fonts.dart';


class GLocationWidget extends StatelessWidget {
  const GLocationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    //final colors = Theme.of(context).colorScheme;

    return Column(
      children: [
        //90.verticalSpace,
        Text(
          'Current Location',
          style: GoogleFonts.outfit(
            fontSize: 12,
            color: Colors.white.withOpacity(0.5),
          ),
        ),
        //4.verticalSpace,
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'California, USA',
              style: GoogleFonts.outfit(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: buttonColor,
              ),
            ),
            SizedBox(width: 5,),
            Icon(
              Ionicons.navigate,
              color: buttonColor,
              size: 18,
            ),
          ],
        ),
      ],
    );
  }
}
