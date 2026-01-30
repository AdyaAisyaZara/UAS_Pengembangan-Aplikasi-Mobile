import 'package:flutter/material.dart';
import 'package:tugas_2/models/character.dart';

class CharacterCard extends StatelessWidget {
  final Character character;
  final VoidCallback onTap;

  const CharacterCard({
    super.key,
    required this.character,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Card(
        color: const Color(0xFFE8EEF6), 
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: character.imageUrl.isNotEmpty
                      ? Image.network(
                          character.imageUrl,
                          width: 70,
                          height: 90,
                          fit: BoxFit.cover,
                        )
                      : Container(
                          width: 70,
                          height: 90,
                          color: Colors.grey.shade300,
                          child: const Icon(Icons.person),
                        ),
                ),

                const SizedBox(width: 14),

                
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        character.name,
                        style: const TextStyle(
                          fontFamily: 'Georgia',
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF243A5E),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        character.house.isNotEmpty
                            ? character.house
                            : 'Unknown House',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF2E3A59),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
