import 'package:flutter/material.dart';

class Hoverbutton extends StatefulWidget {
  final String? image;
  final Function? hover;

  const Hoverbutton({super.key, this.image, this.hover});

  @override
  State<Hoverbutton> createState() => _HoverbuttonState();
}

class _HoverbuttonState extends State<Hoverbutton> {
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (val) {
        widget.hover!();
      },

      child: SizedBox(
        height: 80.0,
        width: 100,
        child: Image.asset(widget.image!),
      ),
    );
  }
}
