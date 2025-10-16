import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:apppokemon/models/pokemon.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      debugShowCheckedModeBanner: false,
      home: Inicio(),
    );
  }
}

class Inicio extends StatefulWidget {
  const Inicio({super.key});

  @override
  State<Inicio> createState() => _InicioState();
}

class _InicioState extends State<Inicio> {
  Pokemon? pokemon;
  int pokemonId = 0;

  @override
  void initState() {
    super.initState();
    getPokemon();
  }

  Future<void> getPokemon() async {
    pokemonId++;

    final response = await Dio().get(
      'https://pokeapi.co/api/v2/pokemon/$pokemonId/',
    );
    pokemon = Pokemon.fromJson(response.data);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('App Pokemones API')),
      body: Center(
        child: Column(
          children: [
            Text(
              pokemon != null
                  ? '#${pokemon!.id.toString().padLeft(3, '0')} - ${pokemon!.name.toUpperCase()}'
                  : 'No data',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            if (pokemon != null) Image.network(pokemon!.sprites.frontDefault),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          getPokemon();
        },
        child: const Icon(Icons.navigate_next_outlined),
      ),
    );
  }
}
