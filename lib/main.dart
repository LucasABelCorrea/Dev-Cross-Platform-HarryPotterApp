import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sorting_hat/class/House.dart';
import 'package:sorting_hat/components/hogwarts_header.dart';
import 'package:sorting_hat/components/hogwarts_logo.dart';
import 'package:sorting_hat/components/house_area.dart';
import 'package:sorting_hat/components/sorting_button.dart';

void main() {
  runApp(SortingHatApp());
}

class SortingHatApp extends StatelessWidget {
  const SortingHatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Chapéu Seletor",
      theme: ThemeData(brightness: Brightness.dark, fontFamily: "Cinzel"),
      home: const SortingHatScreen(),
    );
  }
}

class SortingHatScreen extends StatefulWidget {
  const SortingHatScreen({super.key});

  @override
  State<SortingHatScreen> createState() => _SortingHatScreenState();
}

class _SortingHatScreenState extends State<SortingHatScreen> {
  final List<House> houses = [
    House(
      name: "Grifinória",
      imagePath: "assets/images/gryffindor_1.png",
      color: Colors.red,
    ),
    House(
      name: "Lufa-Lufa",
      imagePath: "assets/images/hufflepuff_1.png",
      color: Colors.amber,
    ),
    House(
      name: "Sonserina",
      imagePath: "assets/images/slytherin_1.png",
      color: Colors.green,
    ),
    House(
      name: "Corvinal",
      imagePath: "assets/images/ravenclaw_1.png",
      color: Colors.blue,
    ),
  ];

  House? selectedHouse;
  SortingState state = SortingState.idle;

  // A próxima linha indica que farei uma chamada assíncrona (Servirá para quando eu clicar no botão)
  Future<void> sortHouse() async {
    if (state != SortingState.idle)
      return; // Se o chapéu não estiver parado (idle), a função termina imediatamente (return).
    // Isso evita que o usuário clique várias vezes no botão enquanto o chapéu já está pensando ou mostrando um resultado.

    setState(() {
      state = SortingState.sorting;
      selectedHouse = null;
    });

    await Future.delayed(Duration(seconds: 3));
    final random = Random();
    final house = houses[random.nextInt(houses.length)];

    setState(() {
      selectedHouse = house;
      state = SortingState.result;
    });

    await Future.delayed(Duration(seconds: 5));

    setState(() {
      selectedHouse = null;
      state = SortingState.idle;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0c0c1e),
      body: SafeArea(
        child: Column(
          children: [
            const HogwartsHeader(),
            Expanded(
              child: HouseArea(house: selectedHouse, state: state)       
            ),
            SortingButton(onPressed: sortHouse, state: state),
            const SizedBox(height: 40)
          ],
        ),
      ),
    );
  }
}
