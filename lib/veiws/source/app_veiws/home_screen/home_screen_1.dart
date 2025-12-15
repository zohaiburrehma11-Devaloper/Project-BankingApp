import 'package:flutter/material.dart';
import 'package:project_2/veiws/components/text_widget.dart';
import 'package:project_2/veiws/utills/constants/assets.dart';
import 'package:project_2/veiws/utills/constants/colors.dart';
class HomeScreen1 extends StatelessWidget {
  const HomeScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Apps_Color.Primary_color_1,
      body: SingleChildScrollView(
        child: Column(children: [
          SizedBox(height: 30,),
          ListTile(
            leading: CircleAvatar(
              radius: 28,
              backgroundImage: AssetImage(Images.confirm),
            ),
            title: TextWidget(data: 'Zohaib Ur Rehman',fontSize: 15,textcolor: Apps_Color.DefaultColor,),
            trailing: Icon(Icons.notifications,color: Apps_Color.DefaultColor,size: 28,),
          ),
          Stack(children: [
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Container(
                height: 680,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: Apps_Color.DefaultColor,
                ),
                child: Column(
                  children: [
                    SizedBox(height: 240,),
                     SizedBox(
                       height:400,
                       child:
                       GridView.builder(
                         itemCount:9,
                         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                           crossAxisCount: 3,),
                         itemBuilder: (context,index){
                           return
                             Container(
                               height:100 ,
                               width: 100,
                               decoration: BoxDecoration(
                                 borderRadius: BorderRadius.circular(10),
                                 color: Apps_Color.DefaultColor_1,
                                 image: DecorationImage(image: AssetImage(Images.confirm)),
                               ),
                             );
                         },
                       ),
                     )
                  ],
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 110),
                child: Container(
                  height: 150,
                  width: 251,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Apps_Color.Primary_color_2,
                  ),
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 85),
                child: Container(
                  height: 165,
                  width: 270,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Apps_Color.SemanticColor_1,
                  ),
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 50),
                child: Container(
                  height: 195,
                  width: 290,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Apps_Color.Primary_color_1,
                  ),
                ),
              ),
            ),
          ],)
        ],),
      ),
    );
  }
}
