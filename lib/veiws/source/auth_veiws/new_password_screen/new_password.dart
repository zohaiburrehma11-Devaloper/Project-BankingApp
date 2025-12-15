import 'package:flutter/material.dart';
import 'package:project_2/veiws/components/text_button_widget.dart';
import 'package:project_2/veiws/components/text_widget.dart';
import 'package:project_2/veiws/source/auth_veiws/new_password_screen/changed_password.dart';
import 'package:project_2/veiws/utills/constants/colors.dart';

import '../../../components/textformfeild_widget.dart';
class NewPassword extends StatefulWidget {
   NewPassword({super.key});

  @override
  State<NewPassword> createState() => _NewPasswordState();
}

class _NewPasswordState extends State<NewPassword> {
  bool IsSecure=true;

   TextEditingController New_Password=TextEditingController();

   TextEditingController Confirm_Password=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(

          children: [
            SizedBox(height: 50,),
            ListTile(
              leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back_ios_new,size: 30,color: Apps_Color.Scecondary_color,)),
              title: TextWidget(data: 'Change Password',fontSize: 17,textcolor: Colors.black,),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 60,left: 5),
              child: Container(
                height: 320,
                width: 327,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Apps_Color.Nuetral_6
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  TextWidget(data: 'Type your new password',fontSize: 12,textcolor: Apps_Color.Natural_2,),
                   SizedBox(height: 10,),
                  Container(
                    height: 40,
                    width: 327,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(width: 1,color: Apps_Color.Natural_2)
                    ),
                    child: Center(
                      child: TextFormField(
                        controller: New_Password,
                        obscureText:IsSecure ,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          suffixIcon:IconButton(
                            onPressed: (){
                              if(IsSecure==true)
                              {
                                IsSecure=false;
                                setState(() {

                                });
                              }
                              else
                              {
                                IsSecure=true;
                                setState(() {

                                });
                              }
                            },
                            icon: Icon(IsSecure==true?Icons.visibility:Icons.visibility_off,),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 30,),
                  TextWidget(data: 'Confirm password',fontSize: 12,textcolor: Apps_Color.Natural_2,),
                  SizedBox(height: 8,),
                  Container(
                    height: 40,
                    width: 327,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(width: 1,color: Apps_Color.Natural_2)
                    ),
                    child: Center(
                      child: TextFormField(
                        controller: Confirm_Password,
                        obscureText:IsSecure ,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          suffixIcon:IconButton(
                            onPressed: (){
                              if(IsSecure==true)
                              {
                                IsSecure=false;
                                setState(() {

                                });
                              }
                              else
                              {
                                IsSecure=true;
                                setState(() {

                                });
                              }
                            },
                            icon: Icon(IsSecure==true?Icons.visibility:Icons.visibility_off,),
                        ),
                      ),
                      ),
                    ),
                  ),
                    SizedBox(height: 70,),
                    TextButtonWidget(Navigate: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>ChangedPassword()));
                    }, text_1: "Change Password",)
                ],),
              ),
            )
          ],
        ),
      ),
    );
  }
}
