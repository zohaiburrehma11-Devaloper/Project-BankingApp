import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_2/veiws/utills/constants/colors.dart';

import '../../../components/email_textformfield_widget.dart';
import '../../../components/text_button_widget.dart';
import '../../../components/text_widget.dart';
import '../../../components/textformfeild_widget.dart';
import '../../../utills/constants/assets.dart';
import '../login_screen/login_screen.dart';


class CreateAccount extends StatefulWidget {
  const CreateAccount({super.key});

  @override
  State<CreateAccount> createState() => _CreateAccountState();
}

class _CreateAccountState extends State<CreateAccount> {
  final TextEditingController EmailController=TextEditingController();
  final TextEditingController userNameController=TextEditingController();
  final TextEditingController PasswrodController=TextEditingController();
  // String policy='';
  bool isAgreed=false;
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

            InkWell(
              onTap: (){
                Navigator.pop(context);
              },
                child: Icon(Icons.arrow_back_ios,color: Apps_Color.DefaultColor,size: 35,)),
            SizedBox(width: 10,),

            TextWidget(data: 'Sign up',fontSize: 18,textcolor: Apps_Color.DefaultColor,)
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
                          TextWidget(data: 'Welcome ',textcolor: Apps_Color.Primary_color_1,fontSize: 21,),
                        ],
                      ),

                      Row(
                        children: [
                          SizedBox(width: 15,),
                          TextWidget(data: 'Hello there, Sign up to continue',textcolor: Apps_Color.Scecondary_color,fontSize: 10,),
                        ],
                      ),
                      SizedBox(height: 30,),
                      Padding(
                        padding: const EdgeInsets.only(left: 45),
                        child: Container(
                          height: 140,
                          width: 220,
                          decoration: BoxDecoration(
                          image: DecorationImage(image: AssetImage(Images.Signup_Image),fit: BoxFit.fill,),
                          ),
                        ),
                      ),
                      SizedBox(height: 40,),
                      EmailTextformfieldWidget(
                          hint_text: 'Enter your Name',
                          icon_color: Apps_Color.DefaultColor,
                          prefix_icon:Icons.drive_file_rename_outline_outlined,
                          EmailorName: userNameController),
                      SizedBox(height: 17,),
                      EmailTextformfieldWidget(
                        EmailorName:EmailController,
                        hint_text: 'Enter your Email',
                        prefix_icon: Icons.mail,
                        icon_color: Apps_Color.Scecondary_color,),
                      SizedBox(height: 17,),
                      TextformfeildWidget(
                        text: 'Enter your Password',
                        tap: (){},
                        preicon: Icons.lock,
                        posticon: Icons.visibility_off,
                        iconcolor: Apps_Color.Natural_3,
                        N_controller: PasswrodController,
                      ),
                      SizedBox(height: 10,),
                      Container(
                        child: Row(children: [
                           InkWell(
                             onTap:(){
                               if(isAgreed==true)
                                 {
                                   isAgreed=false;
                                   setState(() {

                                   });
                                 }
                               else
                                 {
                                  isAgreed=true;
                                  setState(() {

                                  });
                                 }
                             },
                             child: Container(
                               decoration:BoxDecoration(
                                 borderRadius: BorderRadius.circular(8),
                                 border: Border.all(width: 2,color: isAgreed==true?Apps_Color.Primary_color_1:Apps_Color.Scecondary_color),
                               ),
                               child: Icon(Icons.check,color:isAgreed==true? Apps_Color.Primary_color_1:Apps_Color.DefaultColor,),
                             ),
                           ),
                          SizedBox(width: 10,),
                          TextWidget(data: 'By creating an account yo`are \nagreed to our Term and Condition ',fontSize: 10,textcolor: Apps_Color.Scecondary_color,),
                        ],),
                      ),

                      SizedBox(height: 40,),
                      // Text('$policy',style: GoogleFonts.ericaOne(color: Colors.red,fontSize: 15,),),
                      TextButtonWidget(
                        Navigate:(){},
                        text_1: 'Sign Up',
                      ),

                      SizedBox(height: 15,),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [

                        Center(child: TextWidget(data: 'already  have an account?',fontSize: 10,textcolor: Apps_Color.Scecondary_color,),),

                        TextButton(onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
                        }, child: Text('Sign In',style: GoogleFonts.poppins(color: Apps_Color.Primary_color_1,fontSize: 10,),))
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
