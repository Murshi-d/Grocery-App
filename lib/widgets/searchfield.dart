import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:uicons/uicons.dart';

class GSearchBox extends StatelessWidget {
  const GSearchBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Theme(
        data: Theme.of(context).copyWith(
          textSelectionTheme: const TextSelectionThemeData(
            cursorColor: Colors.black54, // Change cursor color here
          ),
        ),
        child: SearchBar(
          backgroundColor: MaterialStateProperty.all(Colors.white),
          elevation: MaterialStateProperty.all(0),
          constraints: const BoxConstraints(minHeight: 45, maxHeight: 45),
          leading: Icon(UIcons.boldRounded.search, size: 17),
          hintText: 'Search for "Grocery"',
          hintStyle: MaterialStateProperty.all(
            GoogleFonts.outfit(fontSize: 12, color: Colors.grey),
          ),
          textStyle: MaterialStateProperty.all(
            GoogleFonts.outfit(
              fontSize: 14,
              color: Colors.black,
              decoration: TextDecoration.none,
            ),
          ),
          padding: MaterialStateProperty.all(
            const EdgeInsets.symmetric(horizontal: 12),
          ),
        ),
      ),
    );
  }
}
