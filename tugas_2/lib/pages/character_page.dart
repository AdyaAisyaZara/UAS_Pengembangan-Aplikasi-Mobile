import 'package:flutter/material.dart';
import 'package:tugas_2/models/character.dart';
import 'package:tugas_2/pages/character_detail_page.dart';
import 'package:tugas_2/services/character_service.dart';
import 'package:tugas_2/widgets/character_card.dart';

class CharacterPage extends StatefulWidget {
  const CharacterPage({super.key});

  @override
  State<CharacterPage> createState() => _CharacterPageState();
}

class _CharacterPageState extends State<CharacterPage> {
  final CharacterService service = CharacterService();

  bool isLoading = true;
  String errorMessage = '';
  List<Character> characters = [];

  Future<void> fetchCharacters() async {
    try {
      characters = await service.getCharacter();
    } catch (e) {
      errorMessage = 'Gagal mengambil data character';
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    fetchCharacters();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (errorMessage.isNotEmpty) {
      return Scaffold(
        body: Center(child: Text(errorMessage)),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F8),
      appBar: AppBar(
        elevation: 0,
        toolbarHeight: 80, 
        backgroundColor: const Color(0xFF6C8EBF),
        title: const Text(
          'Harry Potter Characters',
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
      body: ListView.builder(
        itemCount: characters.length,
        itemBuilder: (context, index) {
          return CharacterCard(
            character: characters[index],
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CharacterDetailPage(
                    characterId: characters[index].id,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
