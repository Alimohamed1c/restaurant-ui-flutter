
import 'package:electronics_store/features/auth/view/siginp_view.dart';
import 'package:electronics_store/root.dart';
import 'package:electronics_store/splash.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main()async {
WidgetsFlutterBinding.ensureInitialized();
 await SystemChrome.setPreferredOrientations(
  [
  
   DeviceOrientation.portraitUp
  
  ]
 );

  runApp(MyApp());
}

class MyApp extends StatefulWidget {
const  MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
     return MaterialApp(
      debugShowCheckedModeBanner: false,
      //title: "Hungry",
      theme: ThemeData(
        splashColor: Colors.transparent,
        scaffoldBackgroundColor: Colors.white
      ),
      home: SiginpView() ,
    );
  }
}
   //Root()
   //SiginpView() ,