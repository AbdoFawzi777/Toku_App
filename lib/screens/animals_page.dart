import 'package:flutter/material.dart';
import '../moduls/number.dart';
import 'package:untitled/components/item.dart';

class AnimalsPage extends StatelessWidget {
  const AnimalsPage({super.key});

  final List<ItemModel> animals = const [
    ItemModel(
        sound: 'sounds/animals/dog.wav',
        image: 'assets/images/animals/cv164.jpg',
        jpName: 'Inu',
        enName: 'dog'),
    ItemModel(
        sound: 'sounds/animals/cat.wav',
        image: 'assets/images/animals/cat.png',
        jpName: 'Neko',
        enName: 'cat'),
    ItemModel(
        sound: 'sounds/animals/bird.wav',
        image: 'assets/images/animals/bird.png',
        jpName: 'Tori',
        enName: 'bird'),
    ItemModel(
        sound: 'sounds/animals/fish.wav',
        image: 'assets/images/animals/fish.png',
        jpName: 'Sakana',
        enName: 'fish'),
    ItemModel(
        sound: 'sounds/animals/rabbit.wav',
        image: 'assets/images/animals/rabbit.png',
        jpName: 'Usagi',
        enName: 'rabbit'),
    ItemModel(
        sound: 'sounds/animals/bear.wav',
        image: 'assets/images/animals/bear.png',
        jpName: 'Kuma',
        enName: 'bear'),
    ItemModel(
        sound: 'sounds/animals/elephant.wav',
        image: 'assets/images/animals/elephant.png',
        jpName: 'Zo',
        enName: 'elephant'),
    ItemModel(
        sound: 'sounds/animals/horse.wav',
        image: 'assets/images/animals/horse.png',
        jpName: 'Uma',
        enName: 'horse'),
    ItemModel(
        sound: 'sounds/animals/monkey.wav',
        image: 'assets/images/animals/monkey.png',
        jpName: 'Saru',
        enName: 'monkey'),
    ItemModel(
        sound: 'sounds/animals/tiger.wav',
        image: 'assets/images/animals/tiger.png',
        jpName: 'Tora',
        enName: 'tiger'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Animals',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xffcf6d20),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        itemBuilder: (context, index) {
          return Item(
            color: const Color(0xffe07b39),
            number: animals[index],
          );
        },
        itemCount: animals.length,
      ),
    );
  }
}