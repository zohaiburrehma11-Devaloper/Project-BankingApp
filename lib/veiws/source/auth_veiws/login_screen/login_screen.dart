import 'package:flutter/material.dart';
import 'package:project_2/veiws/components/text_button_widget.dart';
import 'package:project_2/veiws/components/text_widget.dart';
import 'package:project_2/veiws/components/textformfeild_widget.dart';
import 'package:project_2/veiws/source/auth_veiws/login_screen/auth_contianer.dart';
import 'package:project_2/veiws/utills/constants/assets.dart';
import 'package:project_2/veiws/utills/constants/colors.dart';

import 'create_account.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController EmailController=TextEditingController();
  final TextEditingController PasswrodController=TextEditingController();
  String warning='';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Apps_Color.Primary_color_1,
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(children: [

          SizedBox(height: 35,),

          Row(children: [
            SizedBox(width: 15,),

          Icon(Icons.arrow_back_ios,color: Apps_Color.DefaultColor,size: 35,),
            SizedBox(width: 10,),

            TextWidget(data: 'Sign in',fontSize: 18,textcolor: Apps_Color.DefaultColor,)
          ],),

          Stack(children: [

            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Container(
                height: 680,
                width: double.infinity,
                decoration: BoxDecoration(
                    color: Apps_Color.DefaultColor,
                    borderRadius: BorderRadius.only(topRight: Radius.circular(30),topLeft: Radius.circular(30))
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 13),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10,),
                      Row(
                        children: [
                          SizedBox(width: 15,),
                          TextWidget(data: 'Welcome Back',textcolor: Apps_Color.Primary_color_1,fontSize: 21,),
                        ],
                      ),

                      Row(
                        children: [
                          SizedBox(width: 15,),
                          TextWidget(data: 'Hello there, Sign in to continue',textcolor: Apps_Color.Scecondary_color,fontSize: 10,),
                        ],
                      ),
                      SizedBox(height: 10,),
                      Padding(
                        padding: const EdgeInsets.only(top: 50,left: 50),
                        child: AuthContianer(),
                      ),
                      SizedBox(height: 40,),
                      TextformfeildWidget(
                        text: 'Enter your Emial',
                        preicon: Icons.mail,
                        iconcolor: Apps_Color.Natural_3,
                        N_controller: EmailController,
                        isPassword: false,
                        posticon: Icons.email,
                      ),
                      SizedBox(height: 17,),
                      TextformfeildWidget(
                        text: 'Enter your Password',
                        tap: (){},
                        posticon: Icons.visibility_off,
                        preicon: Icons.lock,
                        iconcolor: Apps_Color.Natural_3,
                        N_controller: PasswrodController,
                        isPassword: true,
                      ),
                      SizedBox(height: 10,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                        InkWell(
                          onTap:(){},
                            child: TextWidget(data: 'Forgot your password?',textcolor: Apps_Color.Natural_3,fontSize: 12,))
                      ],),
                     SizedBox(height: 40,),
                      TextButtonWidget(
                        Navigate:(){
                          String userEmail=EmailController.text;
                          String userPassword=PasswrodController.text;
                          if(userEmail=='Zohaib')
                            {
                             if(userPassword=='kahn804')
                               {
                                 setState(() {
                                   warning='';
                                 });
                                 Navigator.push(context, MaterialPageRoute(builder: (context)=>CreateAccount()));
                               }
                            }
                          else
                            {
                              setState(() {
                                warning='Invalide Email or phone';
                              });
                            }
                        },
                      ),

                      SizedBox(height: 20,),
                      Center(child: ImageIcon(AssetImage
                        (Images.FingerprintImage),
                        size: 30,
                      ),)

                     ],
                  ),
                ),
              ),
            ),



          ],),
        ],),
      ),



    );
  }
}
