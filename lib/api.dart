import 'dart:convert';
import 'package:http/http.dart' as http;
import 'book.dart';

Future<List<Book>> fetchBooks() async {

  final response = await http.get(
    Uri.parse("https://api.sheety.co/83b1d8209e27d3e956f506fd4515ecae/mojeTabulkaKnihovny/list1")
  );

  print(response.body);
  final data = jsonDecode(response.body);

  List booksJson = data["list1"];

  return booksJson.map((e) => Book.fromJson(e)).toList();
}