import 'package:flutter/material.dart';

// Clase Book
class Book {
  String title;
  String author;
  String isbn;
  bool available;

  Book({
    required this.title,
    required this.author,
    required this.isbn,
    this.available = true,
  });
}

// Clase Member
class Member {
  String name;
  String id;
  List<Book> borrowedBooks;

  Member({
    required this.name,
    required this.id,
  }) : borrowedBooks = [];
}

// Clase Library
class Library {
  final List<Book> books = [];
  final List<Member> members = [];

  void addBook(Book book) {
    books.add(book);
  }

  void addMember(Member member) {
    members.add(member);
  }

  bool borrowBook(String isbn, String memberId) {
    final book = books.firstWhere(
        (b) => b.isbn == isbn && b.available,
        orElse: () => Book(title: '', author: '', isbn: '', available: false));
    if (!book.available) return false;

    final member = members.firstWhere(
        (m) => m.id == memberId,
        orElse: () => Member(name: '', id: ''));
    if (member.id == '') return false;

    book.available = false;
    member.borrowedBooks.add(book);
    return true;
  }

  bool returnBook(String isbn, String memberId) {
    final member = members.firstWhere(
        (m) => m.id == memberId,
        orElse: () => Member(name: '', id: ''));
    if (member.id == '') return false;

    final bookIndex =
        member.borrowedBooks.indexWhere((b) => b.isbn == isbn);
    if (bookIndex == -1) return false;

    member.borrowedBooks[bookIndex].available = true;
    member.borrowedBooks.removeAt(bookIndex);
    return true;
  }

  List<Book> availableBooks() {
    return books.where((b) => b.available).toList();
  }

  List<Book> searchBooks(String query) {
    return books
        .where((b) =>
            b.title.toLowerCase().contains(query.toLowerCase()) ||
            b.author.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
}

// Widget principal
class EjercicioDart4 extends StatefulWidget {
  const EjercicioDart4({super.key});

  @override
  State<EjercicioDart4> createState() => _EjercicioDart4State();
}

class _EjercicioDart4State extends State<EjercicioDart4> {
  final Library library = Library();

  final TextEditingController searchController = TextEditingController();
  final TextEditingController memberController = TextEditingController();
  final TextEditingController isbnController = TextEditingController();

  List<Book> searchResults = [];
  String message = '';

  @override
  void initState() {
    super.initState();
    // Datos iniciales
    library.addBook(Book(title: '1984', author: 'George Orwell', isbn: 'B001'));
    library.addBook(Book(title: 'El Quijote', author: 'Cervantes', isbn: 'B002'));
    library.addMember(Member(name: 'Juan', id: 'M001'));
  }

  void _searchBooks() {
    setState(() {
      searchResults = library.searchBooks(searchController.text);
    });
  }

  void _borrowBook() {
    bool success = library.borrowBook(isbnController.text, memberController.text);
    setState(() {
      message = success ? 'Libro prestado correctamente' : 'Error al prestar libro';
    });
  }

  void _returnBook() {
    bool success = library.returnBook(isbnController.text, memberController.text);
    setState(() {
      message = success ? 'Libro devuelto correctamente' : 'Error al devolver libro';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sistema de Biblioteca'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: searchController,
                decoration: const InputDecoration(
                  labelText: 'Buscar libros por título o autor',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _searchBooks,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                ),
                child: const Text('Buscar'),
              ),
              const SizedBox(height: 10),
              ...searchResults.map((b) => ListTile(
                    title: Text(b.title),
                    subtitle: Text('Autor: ${b.author} | ISBN: ${b.isbn} | Disponible: ${b.available ? "Sí" : "No"}'),
                  )),
              const Divider(),
              TextField(
                controller: memberController,
                decoration: const InputDecoration(
                  labelText: 'ID del miembro',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: isbnController,
                decoration: const InputDecoration(
                  labelText: 'ISBN del libro',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: _borrowBook,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    ),
                    child: const Text('Prestar'),
                  ),
                  ElevatedButton(
                    onPressed: _returnBook,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    ),
                    child: const Text('Devolver'),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                message,
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const Divider(),
              const Text(
                'Libros disponibles actualmente:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              ...library.availableBooks().map((b) => ListTile(
                    title: Text(b.title),
                    subtitle: Text('Autor: ${b.author} | ISBN: ${b.isbn}'),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
