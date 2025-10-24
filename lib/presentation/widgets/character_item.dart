import 'package:flutter/material.dart';
import 'package:flutter_breaking/constants/colors.dart';
import 'package:flutter_breaking/constants/strings.dart';
import 'package:flutter_breaking/data/model/characters.dart';

class CharacterItem extends StatelessWidget {
  final Result character;

  const CharacterItem({Key? key, required this.character}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsetsDirectional.fromSTEB(8, 8, 8, 8),
      padding: const EdgeInsetsDirectional.all(4),
      decoration: BoxDecoration(
        color: AppColors.mywhite,
        borderRadius: BorderRadius.circular(8),
      ),
      child: InkWell(
        onTap:  () => Navigator.pushNamed(context, characterdetailsroute,arguments: character),
        child: GridTile(
          child: Hero(
            tag: character.id,

            child: Container(
              color: AppColors.mygrey,
              child: character.image.isNotEmpty
                  ? FadeInImage.assetNetwork(
                      placeholder: 'assets/images/Loading .gif',
                      image: character.image,
                      fit: BoxFit.cover,
                    )
                  : Image.asset(
                      'assets/images/Loading .gif',
                      fit: BoxFit.cover,
                    ),
           ),
          ),
          footer: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            color: Colors.black54,
            alignment: Alignment.bottomCenter,
            child: Text(
              ('${character.name}'),
              style: const TextStyle(
                height: 1.3,
                fontSize: 16,
                color: AppColors.mywhite,
                fontWeight: FontWeight.bold,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
      );
    
  }
}
