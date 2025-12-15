import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_2/veiws/utills/constants/colors.dart';

class TextformfeildWidget extends StatefulWidget {
   TextformfeildWidget({super.key, required this.text, required this.preicon, this.posticon=Icons.person, required this.iconcolor,required this.N_controller,required this.tap,  });
   final String text;
   final IconData preicon;
   final IconData posticon;
   final Color iconcolor;
   final TextEditingController N_controller;
   final VoidCallback? tap;

   @override
  State<TextformfeildWidget> createState() => _TextformfeildWidgetState();
}

class _TextformfeildWidgetState extends State<TextformfeildWidget> {

   bool issecure=true;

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
        obscureText: issecure,
        controller: widget.N_controller,
        decoration: InputDecoration(
         border: InputBorder.none,
          hintStyle: GoogleFonts.poppins(
            color: Apps_Color.Natural_1,
            fontSize: 14,
          ),
          hintText: widget.text,
          prefixIcon: Icon(widget.preicon,color:widget.iconcolor,),
          suffixIcon:IconButton(
              onPressed: (){
                if(issecure==true)
                {
                  issecure=false;
                  setState(() {

                  });
                }
                else
                {
                  issecure=true;
                  setState(() {

                  });
                }
              },
              icon: Icon( issecure== true?widget.posticon:Icons.visibility))
        ),
      ),
    );
  }
}
