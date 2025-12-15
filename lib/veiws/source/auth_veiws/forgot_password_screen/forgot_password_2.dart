import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../components/text_button_widget.dart';
import '../../../components/text_widget.dart';
import '../../../utills/constants/colors.dart';
import '../new_password_screen/new_password.dart';
class Forgorpassword_2 extends StatelessWidget {
  Forgorpassword_2({super.key});
  TextEditingController code=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            SizedBox(height: 25,),
            Row(children: [
              IconButton(onPressed: (){
                Navigator.pop(context);
              }, icon:Icon(Icons.arrow_back_ios_new,color: Apps_Color.Natural_3,size: 30,)),
              TextWidget(data: 'Forgot Password',fontSize: 20,textcolor: Apps_Color.Natural_3,)
            ],),

            Padding(
              padding: const EdgeInsets.only(top: 80,left: 10),
              child: Container(
                height: 310,
                width: 327,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Apps_Color.Nuetral_6,
                ),
                child: Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  TextWidget(data: 'Type a code',fontSize: 15,textcolor: Apps_Color.Natural_2,),
                  SizedBox(height: 20,),
                  Row(
                    children: [
                      Container(
                        height: 44,
                        width: 180,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(width: 2,color: Apps_Color.Natural_2)
                        ),
                        child: TextFormField(
                          keyboardType: TextInputType.datetime,
                          controller: code,
                          decoration: InputDecoration(
                            hintText: '    **** ',
                            hintStyle: GoogleFonts.poppins(color:Apps_Color.Natural_2,fontSize: 13),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      SizedBox(width: 10,),
                      Container(
                        height: 44,
                        width: 125,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Apps_Color.Primary_color_1,
                        ),
                        child: Center(child: TextWidget(data: 'Resend',fontSize: 17,textcolor: Apps_Color.DefaultColor,),),
                      )
                    ],
                  ),
                  SizedBox(height: 30,),
                  TextWidget(data: 'we texted you a code to confirm your phone number',fontSize: 12,textcolor: Apps_Color.Natural_2,),
                  SizedBox(height: 8,),
                  TextWidget(data: 'This code will Expired 10 minuted after this messege .If you don`t get the code',fontSize: 12,textcolor: Apps_Color.Natural_2,),
                  SizedBox(height: 10,),
                  TextButtonWidget(Navigate: (){
                    Navigator.push(context,MaterialPageRoute(builder: (context){
                      return NewPassword();
                    }));
                  }, text_1: 'Change Password',),
                ],),
              ),
            ),
            SizedBox(height: 40,),
            Center(child:
            TextButton(onPressed: (){Navigator.pop(context);}, child: TextWidget(data: 'change your phone no',fontSize: 10,textcolor: Apps_Color.Primary_color_1,))
              ,)
          ],
        ),
      ),
    );
  }
}
