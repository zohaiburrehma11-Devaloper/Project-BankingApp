import 'package:flutter/material.dart';
import 'package:project_2/veiws/components/text_widget.dart';
import 'package:project_2/veiws/utills/constants/colors.dart';



class TextButtonWidget extends StatelessWidget {
  const TextButtonWidget({super.key, required this.Navigate,required this.text_1});
final VoidCallback Navigate;
final String text_1;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: Navigate,
      child: Container(
        height: 44,
        width: 327,
        decoration: BoxDecoration(
          color: Apps_Color.Primary_color_1,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Center(
            child:TextWidget(data: text_1,fontSize: 17,textcolor: Apps_Color.DefaultColor,),
          ),
      ),
    );
  }
}
