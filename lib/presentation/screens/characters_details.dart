import 'package:flutter/material.dart';
import 'package:flutter_breaking/constants/colors.dart';
import 'package:flutter_breaking/data/model/characters.dart';
import 'package:flutter_breaking/presentation/widgets/character_app_bar.dart';
import 'package:flutter_breaking/presentation/widgets/character_info_section.dart';

class CharacterDetailsScreen extends StatelessWidget {
  final Result character;

  const CharacterDetailsScreen({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mygrey,
      body: CustomScrollView(
        slivers: [
          CharacterAppBar(character: character),
          SliverToBoxAdapter(
            child: CharacterInfoSection(character: character),
          ),
        ],
      ),
    );
  }
}
