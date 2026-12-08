import 'package:flutter/material.dart';

import 'package:hive_flutter/hive_flutter.dart';

import 'add_book_screen.dart';

import 'app_theme.dart';



class LibraryScreen extends StatefulWidget {

const LibraryScreen({super.key});



@override

State<LibraryScreen> createState() => _LibraryScreenState();

}



class _LibraryScreenState extends State<LibraryScreen> {

final box = Hive.box('books');



Future<void> goToAddBook() async {

await Navigator.push(

context,

MaterialPageRoute(builder: (_) => const AddBookScreen()),

);

setState(() {});

}



@override

Widget build(BuildContext context) {

return Scaffold(

appBar: AppBar(

backgroundColor: Colors.transparent,

leading: const Icon(Icons.menu_book, color: AppTheme.purpleLight),

title: const Text('My Library'),

actions: [

IconButton(

onPressed: goToAddBook,

icon: const Icon(Icons.add_box, color: AppTheme.purpleLight),

),

],

),

body: ListView.builder(

padding: const EdgeInsets.all(16),

itemCount: box.length,

itemBuilder: (context, index) {

final book = box.getAt(index) as Map;

final bool isAvailable = book['isAvailable'] ?? true;



return Container(

margin: const EdgeInsets.only(bottom: 12),

padding: const EdgeInsets.all(12),

decoration: BoxDecoration(

color: AppTheme.cardDark,

borderRadius: BorderRadius.circular(14),

),

child: Row(

children: [

CircleAvatar(

backgroundColor:

AppTheme.bookColors[index % AppTheme.bookColors.length],

child: const Icon(Icons.book, color: Colors.white),

),

const SizedBox(width: 12),

Expanded(

child: Column(

crossAxisAlignment: CrossAxisAlignment.start,

children: [

Text(

book['title'].toString(),

style: const TextStyle(fontWeight: FontWeight.bold),

),

Text(book['author'].toString()),

const SizedBox(height: 4),

Text(

'\$${book['price']} • ${isAvailable ? 'Available' : 'Out of Stock'}',

style: TextStyle(

color: isAvailable

? Colors.greenAccent

: Colors.redAccent,

fontSize: 12,

),

),

],

),

),

IconButton(

icon: const Icon(Icons.delete, color: Colors.redAccent),

onPressed: () {

box.deleteAt(index);

setState(() {});

},

),

],

),

);

},

),

floatingActionButton: FloatingActionButton(

onPressed: goToAddBook,

backgroundColor: AppTheme.purple,

child: const Icon(Icons.add, color: Colors.white),

),

);

}

}