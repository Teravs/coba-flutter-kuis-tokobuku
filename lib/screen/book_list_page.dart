import 'package:flutter/material.dart';
import '../models/book_model.dart';
import '../core/app_color.dart';
import 'book_detail_page.dart';
import 'login_page.dart';
import 'profile_page.dart';

class BookListPage extends StatefulWidget {
  final String username;

  const BookListPage({super.key, required this.username});

  @override
  State<BookListPage> createState() => _BookListPageState();
}

class _BookListPageState extends State<BookListPage> {

  // menyimpan buku yang di bookmark
  Set<int> bookmarkedBooks = {};

  // fungsi untuk mengurutkan buku (bookmark di atas)
  List<BookModel> getSortedBooks() {
    List<BookModel> sortedList = List.from(bookList);

    sortedList.sort((a, b) {
      int indexA = bookList.indexOf(a);
      int indexB = bookList.indexOf(b);

      bool aBookmarked = bookmarkedBooks.contains(indexA);
      bool bBookmarked = bookmarkedBooks.contains(indexB);

      if (aBookmarked && !bBookmarked) return -1;
      if (!aBookmarked && bBookmarked) return 1;

      return indexA.compareTo(indexB);
    });

    return sortedList;
  }

  @override
  Widget build(BuildContext context) {

    final sortedBooks = getSortedBooks();

    return Scaffold(
      backgroundColor: AppColor.background,

      appBar: AppBar(
        title: Text("Welcome ${widget.username}"),
        backgroundColor: AppColor.primary,
        foregroundColor: Colors.black,

        actions: [

          // PROFILE
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProfilePage(username: widget.username),
                ),
              );
            },
          ),

          // LOGOUT
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) => const LoginPage(),
                ),
                (route) => false,
              );
            },
          ),
        ],
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: sortedBooks.length,
        itemBuilder: (context, index) {

          final book = sortedBooks[index];
          final originalIndex = bookList.indexOf(book);

          bool isBookmarked = bookmarkedBooks.contains(originalIndex);

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            elevation: 3,
            shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            ),

            child: Padding(
              padding: const EdgeInsets.all(10),

              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  // Cover
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.network(
                      book.imgUrl,
                      width: 80,
                      height: 110,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        // Judul + bookmark
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                "${book.title} (${book.year})",
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            IconButton(
                              padding: EdgeInsets.zero,
                              visualDensity: VisualDensity.compact,
                              constraints: const BoxConstraints(),
                              icon: Icon(
                                isBookmarked
                                    ? Icons.bookmark
                                    : Icons.bookmark_border,
                                color: isBookmarked
                                    ? Colors.blue
                                    : Colors.grey,
                              ),
                              onPressed: () {
                                setState(() {
                                  if (isBookmarked) {
                                    bookmarkedBooks.remove(originalIndex);
                                  } else {
                                    bookmarkedBooks.add(originalIndex);
                                  }
                                });
                              },
                            ),
                          ],
                        ),

                        const SizedBox(height: 4),

                        Text(
                          "Author: ${book.author}",
                          style: const TextStyle(color: Colors.grey),
                        ),

                        const SizedBox(height: 2),

                        Text(
                          book.genre,
                          style: const TextStyle(color: Colors.grey),
                        ),

                        const SizedBox(height: 6),

                        Row(
                          children: [
                            const Icon(Icons.star, color: Colors.orange, size: 18),
                            const SizedBox(width: 4),
                            Text("${book.rating}/5"),
                          ],
                        ),

                        const SizedBox(height: 4),

                        Text(
                          "Rp ${book.price.toStringAsFixed(0)}",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),

                        const SizedBox(height: 8),

                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColor.primary,
                            foregroundColor: Colors.black,
                            minimumSize: const Size(110, 36),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    BookDetailPage(book: book),
                              ),
                            );
                          },
                          child: const Text("Pesan"),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}