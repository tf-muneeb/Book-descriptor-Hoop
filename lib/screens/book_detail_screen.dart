import 'package:flutter/material.dart';
import '../book.dart';

class BookDetailScreen extends StatefulWidget {
  final Book book;
  final VoidCallback onBookmarkToggle;

  const BookDetailScreen({super.key, required this.book, required this.onBookmarkToggle});

  @override
  State<BookDetailScreen> createState() => _BookDetailScreenState();
}

class _BookDetailScreenState extends State<BookDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final book = widget.book;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: Icon(book.isBookmarked ? Icons.bookmark : Icons.bookmark_border,),
            onPressed: () {
              widget.onBookmarkToggle();
              setState(() {});
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.06, vertical: 20),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  height: size.height * 0.35,
                  width: size.width * 0.6,
                  color: Colors.indigo.shade100,
                  alignment: Alignment.center,
                  child: const Icon(Icons.menu_book, size: 60, color: Colors.indigo),
                ),
              ),
              const SizedBox(height: 20),
              FittedBox(
                child: Text(book.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 6),
              Text('by ${book.author}', style: TextStyle(fontSize: 15, color: Colors.grey[600])),
              const SizedBox(height: 20),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text('Description', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 8),
              Text(book.description, textAlign: TextAlign.justify, style: const TextStyle(fontSize: 14, height: 1.5)),
            ],
          ),
        ),
      ),
    );
  }
}