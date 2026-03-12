import 'package:flutter/material.dart';
import 'dart:math';
import 'book.dart';
import 'api.dart';
import 'package:firebase_core/firebase_core.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Book Catalog",
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {

  List<Book> randomize(List<Book> books) {
    books.shuffle(Random());
    return books;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Book Catalog")),

      body: FutureBuilder<List<Book>>(

        future: fetchBooks(),

        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final books = randomize(snapshot.data!);
          final displayBooks = books.length > 20 ? books.sublist(0, 20) : books;

          return GridView.builder(
            padding: EdgeInsets.all(10),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,           // 2 knihy vedle sebe
              childAspectRatio: 0.75,      // výška vs šířka karty
              crossAxisSpacing: 10,        // mezera mezi sloupci
              mainAxisSpacing: 10,         // mezera mezi řádky
            ),
            itemCount: displayBooks.length,
            shrinkWrap: true,
            physics: AlwaysScrollableScrollPhysics(), // scrollovat i když je málo knih
            itemBuilder: (context, index) {
              final book = displayBooks[index];
              return Card(
                child: Padding(
                  padding: EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 120,
                        color: Colors.grey[300], // placeholder obrázku
                      ),
                      SizedBox(height: 10),
                      Text(
                        book.title,
                        style: TextStyle(fontWeight: FontWeight.bold),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(book.author),
                      SizedBox(height: 6),
                      Expanded(
                        child: Text(
                          book.description,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
