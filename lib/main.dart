import 'package:flutter/material.dart';
import 'package:movies_app/module/movie/presentation/screens/movies_screen.dart';

import 'core/services/services_locator.dart';
// entry point of the application
void main(){
ServicesLocator().init();
  runApp(MyApp());
}
class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Movies App",
      home: MoviesScreen(),
    );
  }
}


