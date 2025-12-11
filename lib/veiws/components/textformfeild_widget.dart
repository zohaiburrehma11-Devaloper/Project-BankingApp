import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_2/veiws/utills/constants/colors.dart';

class TextformfeildWidget extends StatefulWidget {
   TextformfeildWidget({super.key, required this.text, required this.preicon,required this.posticon, required this.iconcolor,required this.N_controller, this.tap,  this.isPassword=false,});
   final String text;
   final IconData preicon;
   final IconData posticon;
   final Color iconcolor;
   final TextEditingController N_controller;
   final VoidCallback? tap;
   final bool isPassword;

   @override
  State<TextformfeildWidget> createState() => _TextformfeildWidgetState();
}

class _TextformfeildWidgetState extends State<TextformfeildWidget> {
   int selected=0;
   bool hide=true;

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
        controller: widget.N_controller,
        obscureText: widget.isPassword?hide:false,
        decoration: InputDecoration(
         border: InputBorder.none,
          hintStyle: GoogleFonts.poppins(
            color: Apps_Color.Natural_1,
            fontSize: 14,
          ),
          hintText: widget.text,
          prefixIcon: Icon(widget.preicon,color:widget.iconcolor,),
          suffixIcon: widget.isPassword? InkWell(
            onTap: (){
              setState(() {
                hide=!hide;
              });

            },
              child: Icon(
                hide?widget.posticon:Icons.visibility,color:widget.iconcolor),
          ):Icon(Icons.person)
        ),
      ),
    );
  }
}
