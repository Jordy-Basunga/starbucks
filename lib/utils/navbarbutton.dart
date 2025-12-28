import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Navbarbutton extends StatefulWidget {
  final String? title;
  const Navbarbutton({super.key, this.title});

  @override
  State<Navbarbutton> createState() => _NavbarbuttonState();
}

class _NavbarbuttonState extends State<Navbarbutton> {
  Color color = Colors.transparent;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (a) {
        setState(() {
          color = Colors.black87;
        });
      },
      onExit: (a) {
        setState(() {
          color = Colors.transparent;
        });
      },

      child: AnimatedContainer(
        duration: Duration(microseconds: 375),
        curve: Curves.easeInOut,
        margin: EdgeInsets.only(right: 15.0),
        padding: EdgeInsets.symmetric(horizontal: 30.0, vertical: 15.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0),
          border: Border.all(color: color, width: 1.5),
        ),
        child: Text(
          widget.title!,
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: 16.0,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
