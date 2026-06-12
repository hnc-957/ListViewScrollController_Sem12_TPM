import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PokemonPage(),
    );
  }
}

class PokemonPage extends StatefulWidget {
  const PokemonPage({super.key});

  @override
  State<PokemonPage> createState() => _PokemonPageState();
}

class _PokemonPageState extends State<PokemonPage> {
  // Lista dinámica pkemon
  List pokemon = [];

  // SCROLLCONTROLLE
  // inicio de la lista
  final ScrollController controller = ScrollController();

  @override
  void initState() {
    super.initState();

    obtenerPokemon();

       // Escucha  del scroll
    controller.addListener(() {
      print('Posición del scroll GOOOO: ${controller.offset}');

      // cuando se llega al final de la lista
      if (controller.position.pixels ==
          controller.position.maxScrollExtent) {
        print('Llegaste al final regresa mi King');
      }
    });
  }

  // Consumir la API
  Future<void> obtenerPokemon() async {
    final response = await http.get(
      Uri.parse('https://pokeapi.co/api/v2/pokemon?limit=100'),
    );

    final data = jsonDecode(response.body);

    setState(() {
      pokemon = data['results'];
    });
  }

  @override
  void dispose() {
    // SCROLL
    // Libera el widget se destruyeeee
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('POKEAPI + LISTVIEW + SCROLLCONTROLLER'),
      ),

      body: ListView.builder(
        // SCROLLCONTROLLER
        // Conecta el controlador al ListView
        controller: controller,

        itemCount: pokemon.length,

        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                child: Text('${index + 1}'),
              ),
              title: Text(
                pokemon[index]['name'].toUpperCase(),
              ),
            ),
          );
        },
      ),
    );
  }
}