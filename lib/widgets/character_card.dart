import 'package:flutter/material.dart';
import 'package:pertemuan_12/models/character.dart';

class CharacterCard extends StatelessWidget {
  final Character character;

  const CharacterCard({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: NetworkImage(character.imageUrl),
        ),
        title: Text(character.name),
        subtitle: Text(character.status),
      ),
    );
  }
}
