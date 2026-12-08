import 'package:flutter/material.dart';

import 'package:hive_flutter/hive_flutter.dart';

import 'app_theme.dart';



class AddBookScreen extends StatefulWidget {

const AddBookScreen({super.key});



@override

State<AddBookScreen> createState() => _AddBookScreenState();

}



class _AddBookScreenState extends State<AddBookScreen> {

final title = TextEditingController();

final author = TextEditingController();

final price = TextEditingController();

bool isAvailable = true;



@override

Widget build(BuildContext context) {

return Scaffold(

appBar: AppBar(

backgroundColor: Colors.transparent,

title: const Text('Add Book'),

),

body: Padding(

padding: const EdgeInsets.all(16),

child: Column(

children: [

TextField(

controller: title,

decoration: AppTheme.inputStyle('Book Title', Icons.title),

),

const SizedBox(height: 12),

TextField(

controller: author,

decoration: AppTheme.inputStyle('Author', Icons.person),

),

const SizedBox(height: 12),

TextField(

controller: price,

keyboardType: TextInputType.number,

decoration: AppTheme.inputStyle('Price', Icons.attach_money),

),

const SizedBox(height: 12),

SwitchListTile(

tileColor: AppTheme.cardDark,

shape: RoundedRectangleBorder(

borderRadius: BorderRadius.circular(14),

),

title: const Text('Is Available?'),

value: isAvailable,

onChanged: (val) => setState(() => isAvailable = val),

),

const Spacer(),

SizedBox(

width: double.infinity,

height: 48,

child: ElevatedButton.icon(

style: ElevatedButton.styleFrom(

backgroundColor: AppTheme.purple,

foregroundColor: Colors.white,

),

onPressed: () {

if (title.text.trim().isEmpty ||

author.text.trim().isEmpty ||

price.text.trim().isEmpty) {

return;

}



Hive.box('books').add({

'title': title.text.trim(),

'author': author.text.trim(),

'price': price.text.trim(),

'isAvailable': isAvailable,

});



Navigator.pop(context);

},

icon: const Icon(Icons.save),

label: const Text('Save'),

),

),

],

),

),

);

}

}