import 'package:flutter/material.dart';
import 'package:project_2/veiws/utills/constants/assets.dart';
import 'package:project_2/veiws/utills/constants/colors.dart';

class AuthContianer extends StatelessWidget {
  const AuthContianer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 165,
      width: 260,
      decoration: BoxDecoration(
        color: Apps_Color.DefaultColor,
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(top:25,left: 25,),
            child: Container(
              height: 150,
              width: 140,
              decoration: BoxDecoration(
                color: Apps_Color.SemanticColor_5,
                borderRadius: BorderRadius.circular(70),
              ),
              child: Center(child: 
                Image.asset(Images.lockIcon,),)
            ),
          ),

            Padding(
              padding: const EdgeInsets.only(top: 5,left: 50),
              child: CircleAvatar(
                radius: 6,
                backgroundColor: Apps_Color.Primary_color_1,),
            ),
          Padding(
            padding: const EdgeInsets.only(top: 15,left: 150),
            child: CircleAvatar(
              radius: 15,
              backgroundColor: Apps_Color.SemanticColor_1,),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 60,left:0 ),
            child: CircleAvatar(
              radius: 6,
              backgroundColor: Apps_Color.SemanticColor_3,),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 150,left: 150),
            child: CircleAvatar(
              radius: 6,
              backgroundColor: Apps_Color.SemanticColor_2,),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 130,left: 34),
            child: CircleAvatar(
              radius: 10,
              backgroundColor: Apps_Color.SemanticColor_4,),
          ),

        ],
      ),
    );
  }
}
