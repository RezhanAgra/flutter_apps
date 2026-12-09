import 'package:flutter_apps/apps/pages/home_pages.dart';
import 'package:flutter_apps/apps/pages/login_page.dart';
import 'package:material_ui/material_ui.dart'; 

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trip APP',
      theme: ThemeData(colorSchemeSeed: Colors.red, useMaterial3: true),
      routes: {
        '/home': (context) => HomePages()
      },
      home: LoginPages()
      
    );
  }
}