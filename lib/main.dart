import 'package:flutter/material.dart';

void main() {
  runApp(const BibliotecaApp());
}

// datos, añadiendo atributos del enunciado a la clase book
class Book {
  String title;
  int pages;
  bool isFiction;
  String author;

  Book({
    required this.title,
    required this.pages,
    required this.isFiction,
    required this.author,
  });
}

// widget principal de la app
class BibliotecaApp extends StatelessWidget {
  const BibliotecaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mi Biblioteca',
      theme: ThemeData(
        //  estilo de biblioteca
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const BibliotecaScreen(),
    );
  }
}

// pantalla principal con estado
class BibliotecaScreen extends StatefulWidget {
  const BibliotecaScreen({super.key});

  @override
  State<BibliotecaScreen> createState() => _BibliotecaScreenState();
}

class _BibliotecaScreenState extends State<BibliotecaScreen> {
  // lista de libros iniciales
  List<Book> bookList = [
    Book(title: 'Homo Deus: Breve historia del mañana', author: 'Yuval Noah H', pages: 448, isFiction: false),
    Book(title: 'Sapiens: De animales a dioses', author: 'Yuval Noah H.', pages: 496, isFiction: false),
    Book(title: 'El libro negro del emprendedor', author: 'Fernando Trias de Bes', pages: 192, isFiction: false),
    Book(title: 'Harry Potter y el misterio del principe', author: 'J. K. Rowling', pages: 608, isFiction: true),
  ];

  // funcion para mostrar el modal de agregar libro
  void _mostrarDialogoAgregar() {
    // controladores inputs de texto
    TextEditingController titleController = TextEditingController();
    TextEditingController authorController = TextEditingController();
    TextEditingController pagesController = TextEditingController();
    bool isFictionNew = true; // por defecto entra como ficcion

    showDialog(
      context: context,
      builder: (BuildContext context) {
        //  para poder actualizar el switch del modal
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            // ventanita emergente
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              title: const Text('Añadir libro', style: TextStyle(color: Colors.indigo)),
              content: SingleChildScrollView( // scroll para que el teclado no tape todo
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // input para el titulo
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(labelText: 'Titulo del libro', prefixIcon: Icon(Icons.book)),
                    ),
                    // input para el autor
                    TextField(
                      controller: authorController,
                      decoration: const InputDecoration(labelText: 'Autor', prefixIcon: Icon(Icons.person)),
                    ),
                    // input para paginas
                    TextField(
                      controller: pagesController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Numero de paginas', prefixIcon: Icon(Icons.numbers)),
                    ),
                    const SizedBox(height: 15),
                    // elegir el tipo ficcion o no
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Es ficcion??'),
                        Switch(
                          activeColor: Colors.indigo,
                          value: isFictionNew,
                          onChanged: (bool valor) {
                            setStateDialog(() {
                              isFictionNew = valor;
                            });
                          },
                        ),
                      ],
                    )
                  ],
                ),
              ),
              actions: [
                // boton para cancelar
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancelar', style: TextStyle(color: Colors.grey)),
                ),
                // boton para guardar libro
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
                  onPressed: () {
                    // setstate para actualizar la lista en pantalla
                    setState(() {
                      bookList.add(
                        Book(
                          title: titleController.text,
                          author: authorController.text,
                          // si falla va 0
                          pages: int.tryParse(pagesController.text) ?? 0,
                          isFiction: isFictionNew,
                        ),
                      );
                    });
                    Navigator.pop(context); // cierra
                  },
                  child: const Text('Guardar', style: TextStyle(color: Colors.white)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('👨🏽‍💻📖Mi Biblioteca 📗', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.indigo,
        centerTitle: true,
      ),

      // lista para las tarjetas
      body: ListView.builder(
        itemCount: bookList.length,
        itemBuilder: (context, index) {
          final book = bookList[index];

          // dise;o de la tarjeta del libro
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            color: Colors.white,
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  // emoji libro
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.indigo.shade50,
                    child: const Text('📚', style: TextStyle(fontSize: 28)),
                  ),
                  const SizedBox(width: 16),

                  //  para evitar overflow en titulos largos
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          book.title,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          book.author,
                          style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
                        ),
                        const SizedBox(height: 4),
                        // muestra la cantidad de paginas
                        Text(
                          '${book.pages} paginas',
                          style: TextStyle(fontSize: 14, color: Colors.indigo.shade400, fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 8),

                        // chip de color para el genero
                        Chip(
                          label: Text(
                            book.isFiction ? 'Ficción' : 'No Ficción',
                            style: TextStyle(
                              color: book.isFiction ? Colors.blue.shade800 : Colors.orange.shade900,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                          backgroundColor: book.isFiction ? Colors.blue.shade100 : Colors.orange.shade100,
                          side: BorderSide.none,
                          padding: EdgeInsets.zero,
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

      //  boton flotante para agregar mas libros
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _mostrarDialogoAgregar,
        backgroundColor: Colors.indigoAccent,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Agregar Libro', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }
}