import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_2/veiws/components/text_widget.dart';
import 'package:project_2/veiws/utills/constants/colors.dart';

class Forgorpassword extends StatelessWidget {
   Forgorpassword({super.key});
  TextEditingController phone=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 242,
            width: 327,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Apps_Color.DefaultColor,
            ),
            child: Column(children: [
              TextWidget(data: 'Type your phone number',fontSize: 15,textcolor: Apps_Color.Natural_2,),
              SizedBox(height: 20,),
              TextFormField(
                controller: phone,
                decoration: InputDecoration(
                  hintText: '(+92)',
                  hintStyle: GoogleFonts.poppins(color:Apps_Color.Natural_2,fontSize: 13),
                  border: InputBorder.none,
                ),
              ),
              SizedBox(height: 30,),
              TextWidget(data: 'We send you to a code to verify your phone no',fontSize: 17,textcolor: Apps_Color.Scecondary_color,),
            ],),
          )
        ],
      ),
    );
  }
}
