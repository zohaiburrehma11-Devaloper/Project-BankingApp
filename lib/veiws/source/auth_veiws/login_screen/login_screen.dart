import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_2/veiws/components/email_textformfield_widget.dart';
import 'package:project_2/veiws/components/text_button_widget.dart';
import 'package:project_2/veiws/components/text_widget.dart';
import 'package:project_2/veiws/components/textformfeild_widget.dart';
import 'package:project_2/veiws/source/app_veiws/home_screen/home_screen_1.dart';
import 'package:project_2/veiws/source/auth_veiws/forgot_password_screen/forgorpassword_1.dart';
import 'package:project_2/veiws/source/auth_veiws/login_screen/auth_contianer.dart';
import 'package:project_2/veiws/source/auth_veiws/signup_screen/create_account.dart';
import 'package:project_2/veiws/utills/constants/assets.dart';
import 'package:project_2/veiws/utills/constants/colors.dart';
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
                  padding: const EdgeInsets.only(left: 15),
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
                      SizedBox(height: 35,),
                      EmailTextformfieldWidget(
                        EmailorName:EmailController,
                        hint_text: 'Enter your Email',
                        prefix_icon: Icons.mail,
                        icon_color: Apps_Color.Scecondary_color,),
                      SizedBox(height: 15,),
                      TextformfeildWidget(
                        text: 'Enter your Password',
                        tap: (){},
                        preicon: Icons.lock,
                        posticon: Icons.visibility_off,
                        iconcolor: Apps_Color.Natural_3,
                        N_controller: PasswrodController,
                      ),
                      SizedBox(height: 10,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                        InkWell(
                          onTap:(){
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>Forgorpassword_1()));
                          },
                            child: TextWidget(data: 'Forgot your password?',textcolor: Apps_Color.Natural_3,fontSize: 12,))
                      ],),
                     SizedBox(height: 10,),
                      Text('$warning',style: GoogleFonts.ericaOne(color: Colors.red,fontSize: 15,),),
                      SizedBox(height: 10,),
                      TextButtonWidget(
                        text_1: 'Sign in',
                        Navigate:(){
                          String userEmail=EmailController.text;
                          String userPassword=PasswrodController.text;
                          if(userEmail=='Zohaib')
                            {
                             if(userPassword=='khan804')
                               {
                                 warning='';
                                 setState(() {

                                 });
                                 Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen1()));
                               }
                             else
                               {
                                 warning='Invalid password';
                                 setState(() {

                                 });
                               }
                            }
                          else
                            {
                              warning='Invalide Email or phone';
                              setState(() {

                              });
                            }
                        },
                      ),
                      SizedBox(height: 15,),
                       Center(
                         child: ImageIcon(
                          AssetImage
                          (Images.FingerprintImage),
                          size: 60,
                           color: Apps_Color.Primary_color_1,
                                               ),
                       ),
                       Row(
                         mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                         Center(child: TextWidget(data: 'don`t have any account?',fontSize: 10,textcolor: Apps_Color.Scecondary_color,),),
                          TextButton(onPressed: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context){
                              return CreateAccount();
                            }));
                          }, child: Text('Sign Up',style: GoogleFonts.poppins(color: Apps_Color.Primary_color_1,fontSize: 10,),))
                       ],)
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
