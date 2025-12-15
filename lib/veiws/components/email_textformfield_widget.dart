import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../utills/constants/colors.dart';
class EmailTextformfieldWidget extends StatelessWidget {
  EmailTextformfieldWidget({super.key,required this.hint_text,required this.icon_color,required this.prefix_icon, required this.EmailorName,});
final TextEditingController EmailorName;
final String hint_text;
  final Color icon_color;
  final IconData prefix_icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      width: 324,
      decoration: BoxDecoration(
        color: Apps_Color.DefaultColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color:Apps_Color.Natural_2 ),
      ),
      child: TextFormField(
        controller: EmailorName,
          decoration: InputDecoration(
          border: InputBorder.none,
          hintStyle: GoogleFonts.poppins(
          color: Apps_Color.Natural_1,
          fontSize: 14,
      ),
      hintText: hint_text,
       prefixIcon: Icon(prefix_icon) ,
      )
      ),
    );
  }
}
