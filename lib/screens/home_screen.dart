import 'package:flutter/material.dart';
import '../book.dart';
import 'book_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Book> books = getBooks();
  final searchController = TextEditingController();
  String query = '';
  int currentNavIndex = 0;

  List<Book> get filteredBooks {
    final list = books.where((b) {
      final q = query.toLowerCase();
      return b.title.toLowerCase().contains(q) || b.author.toLowerCase().contains(q);
    }).toList();

    list.sort((a, b) => (b.isBookmarked ? 1 : 0) - (a.isBookmarked ? 1 : 0));
    return list;
  }

  void toggleBookmark(Book book) {
    setState(() => book.isBookmarked = !book.isBookmarked);
  }

  void openBook(Book book) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BookDetailScreen(book: book, onBookmarkToggle: () => toggleBookmark(book)),
      ),
    ).then((_) => setState(() {}));
  }

  void onNavTap(int index) {
    if (index != 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Demo icons')),
      );
      return;
    }
    setState(() => currentNavIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bookmarkedCount = books.where((b) => b.isBookmarked).length;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(title: const Text('Book Descriptor', style: TextStyle(color: Colors.white),), backgroundColor: Colors.indigo, elevation: 0),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.05, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: searchController,
                onChanged: (val) => setState(() => query = val),
                decoration: InputDecoration(
                  hintText: 'Search by title or author',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 10),
              if (bookmarkedCount > 0)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    children: [
                      const Icon(Icons.bookmark, size: 16, color: Colors.indigo),
                      const SizedBox(width: 4),
                      Text('$bookmarkedCount bookmarked', style: TextStyle(fontSize: 12, color: Colors.grey[700])),
                    ],
                  ),
                ),
              Expanded(
                child: filteredBooks.isEmpty
                    ? const Center(child: Text('No books found'))
                    : LayoutBuilder(
                  builder: (context, constraints) {
                    final crossAxisCount = constraints.maxWidth > 700
                        ? 4
                        : (constraints.maxWidth > 450 ? 3 : 2);
                    return GridView.builder(
                      itemCount: filteredBooks.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.62,
                      ),
                      itemBuilder: (context, index) {
                        final book = filteredBooks[index];
                        return BookCard(
                          book: book,
                          onTap: () => openBook(book),
                          onBookmarkToggle: () => toggleBookmark(book),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentNavIndex,
        onTap: onNavTap,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.indigo,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home, color: Colors.indigo,), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark, color: Colors.indigo,), label: 'Bookmarks'),
          BottomNavigationBarItem(icon: Icon(Icons.person, color: Colors.indigo,), label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.settings, color: Colors.indigo,), label: 'Settings'),
        ],
      ),
    );
  }
}

class BookCard extends StatelessWidget {
  final Book book;
  final VoidCallback onTap;
  final VoidCallback onBookmarkToggle;

  const BookCard({
    super.key,
    required this.book,
    required this.onTap,
    required this.onBookmarkToggle,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 6, offset: const Offset(0, 3))],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    color: Colors.indigo.shade100,
                    alignment: Alignment.center,
                    child: const Icon(Icons.menu_book, size: 40, color: Colors.indigo),
                  ),
                  Positioned(
                    top: 6,
                    right: 6,
                    child: GestureDetector(
                      onTap: onBookmarkToggle,
                      child: CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.black54,
                        child: Icon(
                          book.isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(book.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 2),
                  Text(book.author, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}