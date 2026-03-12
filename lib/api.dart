import 'package:cloud_firestore/cloud_firestore.dart';
import 'book.dart';

Future<List<Book>> fetchBooks() async {
  // TODO: Update collection name to match your Firestore structure.
  const collectionName = "yourCollection";

  final snapshot =
      await FirebaseFirestore.instance.collection(collectionName).get();

  print("Firestore: fetched ${snapshot.docs.length} docs from $collectionName");

  return snapshot.docs
      .map((doc) => Book.fromJson(doc.data()))
      .toList();
}
