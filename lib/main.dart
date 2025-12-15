import 'package:flutter/material.dart';
import 'package:project_2/veiws/source/app_veiws/home_screen/home_screen_1.dart';
import 'package:project_2/veiws/source/auth_veiws/forgot_password_screen/forgot_password_2.dart';
import 'package:project_2/veiws/source/auth_veiws/login_screen/login_screen.dart';
import 'package:project_2/veiws/source/auth_veiws/new_password_screen/new_password.dart';
import 'package:project_2/veiws/source/auth_veiws/signup_screen/create_account.dart';
void main(){
  runApp(MyApp());
}
class MyApp extends StatefulWidget {
   MyApp({super.key});

  @override
  State<MyApp> createState() => _MyappState();
}

class _MyappState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:HomeScreen1(),
    );
  }
}
// Center(
// child: Column(children: [
// Row(
// children: [
// Text('C++ Programmig language'),
// Radio(value: 'cpp',
// groupValue: course,
// onChanged: (value){
// course=value!;
// setState(() {
//
// });
//
// }),
//
// ],
// ),
// Row(
// children: [
// Text('Flutter development'),
// Radio(value: 'flutter',
// groupValue: course,
// onChanged: (value){
// course=value!;
// setState(() {
//
// });
//
// }),
// ],
// ),
// //-----------------------
// Row(
// children: [
// Text('C++ Programmig language'),
// Radio(value: 'male',
// groupValue: gender,
// onChanged: (value){
// gender=value!;
// setState(() {
//
// });
//
// }),
//
// ],
// ),
// Row(
// children: [
// Text('Flutter development'),
// Radio(value: 'female',
// groupValue: gender,
// onChanged: (value){
// gender=value!;
// setState(() {
//
// });
//
// }),
// ],
// ),
// ],),
// ),