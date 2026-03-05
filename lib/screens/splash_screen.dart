import 'package:flutter/material.dart';
import 'package:my_app/screens/home_page.dart';
import 'package:my_app/screens/login_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState(){
    super.initState();
    navigateToNextScreen();

  }

  Future<void> navigateToNextScreen() async{
    await Future.delayed(Duration(seconds:2),);
    bool isLoggedIn = await loginStatusCheck();      

    if(isLoggedIn){
      if(mounted){Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=> Homepage()));}
    }else{
      if(mounted){Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=>LoginPage()));}
    }
 
  }

  Future<bool> loginStatusCheck() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isLoggedIn = prefs.getBool('isLoggedIn')?? false;
    return isLoggedIn;
  }
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
       backgroundColor:  Color.fromARGB(255, 223, 125, 179),
      body: Center(
        child: Icon(Icons.phone),
      ),
    );
  }
}