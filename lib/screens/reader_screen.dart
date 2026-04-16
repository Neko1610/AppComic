import 'package:flutter/material.dart';
import '../models/comic.dart';

class ReaderScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final comic = ModalRoute.of(context)!.settings.arguments as Comic;

    return Scaffold(
      backgroundColor: Colors.black, 
      appBar: AppBar(
        title: Text(comic.title),
        backgroundColor: Colors.black,
      ),
      body: ListView.builder(
        padding: EdgeInsets.zero, // bỏ padding
        itemCount: comic.pages.length,
        itemBuilder: (context, index) {
          return Image.network(
            comic.pages[index],
            width: double.infinity,
            fit: BoxFit.fitWidth, // full ngang
            loadingBuilder: (context, child, progress) {
              if (progress == null) return child;
              return Container(
                height: 300,
                alignment: Alignment.center,
                child: CircularProgressIndicator(),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 300,
                alignment: Alignment.center,
                child: Icon(Icons.broken_image, color: Colors.white),
              );
            },
          );
        },
      ),
    );
  }
}