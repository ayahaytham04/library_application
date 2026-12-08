import 'package:flutter/material.dart';

import 'package:hive_flutter/hive_flutter.dart';

import 'app_theme.dart';

import 'library_screen.dart';



void main() async {

WidgetsFlutterBinding.ensureInitialized();

await Hive.initFlutter();

await Hive.openBox('books');



runApp(const MyApp());

}



class MyApp extends StatelessWidget {

const MyApp({super.key});



@override

Widget build(BuildContext context) {

return MaterialApp(

debugShowCheckedModeBanner: false,

theme: AppTheme.darkTheme,

home: const LibraryScreen(),

);

}

}