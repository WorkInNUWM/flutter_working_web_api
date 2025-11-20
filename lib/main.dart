// import 'dart:ffi';

import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

// Map<int, dynamic> mapBooks = {};
Map<int, dynamic> mapBooks = {};
void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  _MyAppState createState() {
    return _MyAppState();
  }
}

class _MyAppState extends State<MyApp> {
  Future<Map<int, dynamic>> getBooks() async {
    // This example uses the Google Books API to search for books about http.
    // https://developers.google.com/books/docs/overview
    // var url = Uri.https('www.googleapis.com', '/books/v1/volumes', {
    //   'q': '{http}',
    // });
    var url = Uri.https(
      'my-json-server.typicode.com',
      'dmitrijt9/book-api-mock/books',
    );
    print(url);
    // https://my-json-server.typicode.com/dmitrijt9/book-api-mock/books

    // Await the http get response, then decode the json-formatted response.
    var response = await http.get(url);
    if (response.statusCode == 200) {
      var jsonresult = jsonDecode(response.body);
      // print(jsonresult[0]);
      for (var item in jsonresult) {
        //   // print(item["id"]);
        //   // print(item["title"]);
        // mapBooks[item['id']] = item['title'];
        // mapBooks[item['id']] = item['title'];
        mapBooks[item['id']] = item;
        // print(item);
      }
      var itemCount = mapBooks.length;
      print('Number of books about http: $itemCount.');
    } else {
      print('Request failed with status: ${response.statusCode}.');
    }
    return mapBooks;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: Scaffold(
        body: FutureBuilder(
          future: getBooks(),
          builder: (BuildContext ctx, AsyncSnapshot snapshot) {
            if (snapshot.data == null) {
              return Text("Download...");
            } else {
              print(snapshot.data.toString());
              return _listViewVerticalDynamic(snapshot.data);
            }
          },
        ),
        appBar: AppBar(
          title: Text("Books"),
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
        ),
      ),
    );
  }
}

Widget _listViewVerticalDynamic(Map<int, dynamic> mapBooks) {
  return ListView.builder(
    padding: const EdgeInsets.all(8.0),
    itemCount: mapBooks.length,
    // itemBuilder:(BuildContext context,int index) => Text(groups[index], style: const TextStyle(fontSize: textSize) ),
    itemBuilder: (BuildContext context, int index) {
      //other commands
      print(mapBooks[index + 1]);
      return Text(
        '${index+1}. Book "${mapBooks[index + 1]["title"]}" has ${mapBooks[index + 1]["pages"]} pages',
        style: const TextStyle(fontSize: 15),
      );
    },
  );
}
