import 'package:flutter/material.dart';
import 'package:flutter_breaking/constants/colors.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_breaking/data/model/characters.dart';

class CharacterInfoSection extends StatefulWidget {
  final Result character;

  const CharacterInfoSection({super.key, required this.character});

  @override
  State<CharacterInfoSection> createState() => _CharacterInfoSectionState();
}

class _CharacterInfoSectionState extends State<CharacterInfoSection> {
  double userRating = 0;

  Widget _infoItem(String title, String value) {
    return RichText(
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        children: [
          TextSpan(
            text: title,
            style: const TextStyle(
              color: AppColors.mywhite,
              fontWeight: FontWeight.bold,
            ),
          ),
          TextSpan(
            text: value,
            style: const TextStyle(
              color: AppColors.mywhite,
              fontWeight: FontWeight.normal,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider(double endIndent) => Divider(
        color: AppColors.mygreen,
        height: 30,
        endIndent: endIndent,
        thickness: 3,
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.fromLTRB(14, 14, 14, 0),
      decoration: BoxDecoration(
        color: AppColors.mygrey,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _infoItem('Job : ', widget.character.location.name),
          _divider(315),
          _infoItem('Appeared in : ',
              widget.character.episode.map((e) => e.split('/').last).join(', ')),
          _divider(250),
          _infoItem('Status : ', widget.character.status),
          _divider(300),
          _infoItem('Species : ', widget.character.species),
          _divider(295),
          _infoItem('Gender : ', widget.character.gender),
          _divider(300),
          _infoItem('Origin : ', widget.character.origin.name),
          _divider(310),
          _infoItem('Created : ', widget.character.created),
          _divider(310),

          const SizedBox(height: 25),
          const Text(
            "⭐ Rate this character:",
            style: TextStyle(
              color: AppColors.mywhite,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),

          
          Center(
            child: RatingBar.builder(
              initialRating: userRating,
              minRating: 1,
              allowHalfRating: true,
              itemCount: 5,
              itemPadding: const EdgeInsets.symmetric(horizontal: 3.0),
              itemBuilder: (context, _) => const Icon(
                Icons.star,
                color: AppColors.myyellow,
              ),
              onRatingUpdate: (rating) {
                setState(() {
                  userRating = rating;
                });
              },
            ),
          ),

          const SizedBox(height: 10),
          if (userRating > 0)
            Center(
              child: Text(
                "You rated this character: ${userRating.toStringAsFixed(1)} ⭐",
                style: const TextStyle(
                  color: AppColors.mygreen,
                  fontSize: 16,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
