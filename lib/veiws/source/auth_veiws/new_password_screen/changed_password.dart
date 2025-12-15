import 'package:flutter/material.dart';
import 'package:project_2/veiws/components/text_button_widget.dart';
import 'package:project_2/veiws/components/text_widget.dart';
import 'package:project_2/veiws/utills/constants/assets.dart';
import 'package:project_2/veiws/utills/constants/colors.dart';
class ChangedPassword extends StatelessWidget {
  const ChangedPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 30,),
          IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back_ios_new,size: 30,color: Colors.black,)),
          SizedBox(height: 20,),
          Image(image: AssetImage(Images.confirm)),
          SizedBox(height: 20,),
          Center(child: TextWidget(data: 'Changed password Successfully!',fontSize: 14,textcolor: Apps_Color.Primary_color_1,)),
          SizedBox(height: 30,),
          Center(child: TextWidget(data: 'You have Successfully changed the password.',fontSize: 11,textcolor: Apps_Color.Natural_2,),),
          Center(child: TextWidget(data: 'Please use new password when Sign In',fontSize: 11,textcolor: Apps_Color.Natural_2,),),
          SizedBox(height: 25,),
          Center(child: TextButtonWidget(Navigate: (){
            // Navigator.push(context, MaterialPageRoute(builder: (context)=>));
          }, text_1: 'Ok'))

        ],
      ),
    );
  }
}
