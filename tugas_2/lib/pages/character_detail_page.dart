import 'package:flutter/material.dart';
import 'package:tugas_2/models/character.dart';
import 'package:tugas_2/services/character_service.dart';

class CharacterDetailPage extends StatefulWidget {
  final String characterId;

  const CharacterDetailPage({
    super.key,
    required this.characterId,
  });

  @override
  State<CharacterDetailPage> createState() => _CharacterDetailPageState();
}

class _CharacterDetailPageState extends State<CharacterDetailPage> {
  final CharacterService service = CharacterService();
  late Future<Character> character;

  @override
  void initState() {
    super.initState();
    character = service.getCharacterDetail(widget.characterId);
  }

  Widget buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: Color(0xFF2E3A59), 
              ),
            ),
          ),
          Expanded(
            child: Text(
              value.isEmpty ? "-" : value,
              style: const TextStyle(
                fontSize: 15,
                color: Color(0xFF2E3A59),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F8),
      appBar: AppBar(
        elevation: 0,
        toolbarHeight: 80, 
        backgroundColor: const Color(0xFF6C8EBF),
        title: const Text(
          'Detail Character',
          style: TextStyle(
            fontFamily: 'Georgia',
            fontSize: 24,             
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder<Character>(
        future: character,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Gagal memuat detail'));
          }

          final data = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Card(
              color: const Color(0xFFE8EEF6), 
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: data.imageUrl.isNotEmpty
                          ? Image.network(
                              data.imageUrl,
                              width: 140,
                              height: 200,
                              fit: BoxFit.cover,
                            )
                          : Container(
                              width: 140,
                              height: 200,
                              color: Colors.grey.shade300,
                              child: const Icon(Icons.person, size: 80),
                            ),
                    ),

                    const SizedBox(width: 18),

                    
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data.name,
                            style: const TextStyle(
                              fontFamily: 'Georgia',
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF243A5E),
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Divider(thickness: 1.2),

                          buildRow("Gender", data.gender),
                          buildRow("House", data.house),
                          buildRow("Species", data.species),
                          buildRow("Ancestry", data.ancestry),
                          buildRow("Date of Birth", data.dateOfBirth),
                          buildRow("Eye Colour", data.eyeColour),
                          buildRow("Hair Colour", data.hairColour),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
