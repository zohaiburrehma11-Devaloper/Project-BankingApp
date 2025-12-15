import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_2/veiws/components/text_button_widget.dart';
import 'package:project_2/veiws/components/text_widget.dart';
import 'package:project_2/veiws/utills/constants/colors.dart';

import 'forgot_password_2.dart';

class Forgorpassword_1 extends StatelessWidget {
   Forgorpassword_1({super.key});
  TextEditingController phone=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 25,),
            Row(children: [
              IconButton(onPressed: (){
                Navigator.pop(context);
              }, icon:Icon(Icons.arrow_back_ios_new,color: Apps_Color.Natural_3,size: 30,)),
              TextWidget(data: 'Forgot Password',fontSize: 20,textcolor: Apps_Color.Natural_3,)
            ],),

          Padding(
            padding: const EdgeInsets.only(top: 117,left: 10),
            child: Container(
              height: 242,
              width: 327,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Apps_Color.Nuetral_6,
              ),
              child: Column(children: [
                TextWidget(data: 'Type your phone number',fontSize: 15,textcolor: Apps_Color.Natural_2,),
                SizedBox(height: 20,),
                Container(
                  height: 44,
                  width: 324,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(width: 2,color: Apps_Color.Natural_2)
                  ),
                  child: TextFormField(
                    keyboardType: TextInputType.phone,
                    controller: phone,
                    decoration: InputDecoration(
                      hintText: '  (+92)',
                      hintStyle: GoogleFonts.poppins(color:Apps_Color.Natural_2,fontSize: 13),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                SizedBox(height: 30,),
                TextWidget(data: 'A messege has been sent to your to provided phone no to verify your Email',fontSize: 10,textcolor: Apps_Color.Scecondary_color,),
                SizedBox(height: 10,),
                TextButtonWidget(Navigate: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Forgorpassword_2()));
                }, text_1: 'Send'),
              ],),
            ),
          )
        ],
      ),
    );
  }
}

