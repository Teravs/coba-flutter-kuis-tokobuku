class BookModel {
  String title;
  String author;
  String genre;
  String publisher;
  int year;
  int pages;
  double rating;
  double price;
  String synopsis;
  String imgUrl;
  String bookUrl;

  BookModel({
    required this.title,
    required this.author,
    required this.genre,
    required this.publisher,
    required this.year,
    required this.pages,
    required this.rating,
    required this.price,
    required this.synopsis,
    required this.imgUrl,
    required this.bookUrl,
  });
}

List<BookModel> bookList = [
  BookModel(
    title: "Atomic Habits",
    author: "James Clear",
    genre: "Self Improvement",
    publisher: "Avery",
    year: 2018,
    pages: 320,
    rating: 4.8,
    price: 120000,
    synopsis:
        "Atomic Habits explains how small daily habits can lead to remarkable results. James Clear provides practical strategies for building good habits and breaking bad ones.",
    imgUrl:
        "https://images-na.ssl-images-amazon.com/images/I/91bYsX41DVL.jpg",
    bookUrl: "https://jamesclear.com/atomic-habits",
  ),

  BookModel(
    title: "Rich Dad Poor Dad",
    author: "Robert T. Kiyosaki",
    genre: "Finance",
    publisher: "Warner Books",
    year: 1997,
    pages: 336,
    rating: 4.7,
    price: 95000,
    synopsis:
        "Rich Dad Poor Dad teaches financial literacy and how the rich think about money differently. The book contrasts the mindset of the author's two father figures.",
    imgUrl:
        "https://images-na.ssl-images-amazon.com/images/I/81bsw6fnUiL.jpg",
    bookUrl: "https://en.wikipedia.org/wiki/Rich_Dad_Poor_Dad",
  ),

  BookModel(
    title: "The Psychology of Money",
    author: "Morgan Housel",
    genre: "Finance",
    publisher: "Harriman House",
    year: 2020,
    pages: 256,
    rating: 4.6,
    price: 110000,
    synopsis:
        "The Psychology of Money explores how people's behavior and emotions influence financial decisions more than technical knowledge.",
    imgUrl:
        "https://images-na.ssl-images-amazon.com/images/I/71g2ednj0JL.jpg",
    bookUrl: "https://en.wikipedia.org/wiki/The_Psychology_of_Money",
  ),
];