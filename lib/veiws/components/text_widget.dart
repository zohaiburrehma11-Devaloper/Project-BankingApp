import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_2/veiws/utills/constants/colors.dart';
class TextWidget extends StatelessWidget {
  final String data;
  final Color textcolor;
  final FontWeight weight;
  final double fontSize;
  const TextWidget({super.key,
    this.fontSize=25,
    required this .data,this.textcolor=Colors.white70,this.weight=FontWeight.w600});

  @override
  Widget build(BuildContext context) {
    return Text(data,style: GoogleFonts.poppins(color:textcolor,fontSize: fontSize,fontWeight: weight),);
  }
}
