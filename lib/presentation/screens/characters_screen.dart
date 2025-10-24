import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_breaking/constants/colors.dart';
import 'package:flutter_breaking/data/model/characters.dart';
import 'package:flutter_breaking/presentation/widgets/character_item.dart';
import 'package:flutter_breaking/business_logic/cubit/characters_cubit.dart';

class CharactersScreen extends StatefulWidget {
  const CharactersScreen({super.key});

  @override
  State<CharactersScreen> createState() => _CharactersScreenState();
}

class _CharactersScreenState extends State<CharactersScreen> {
  List<Result>? allCharacters;
  List<Result>? searchedForCharacters;
  bool _isSearching = false;
  final _searchTextController = TextEditingController();

  @override
  void initState() {
    super.initState();
    BlocProvider.of<CharactersCubit>(context).getAllCharacters();
  }

  Widget buildSearchItem() {
    return TextField(
      controller: _searchTextController,
      cursorColor: AppColors.mycyan,
      decoration: InputDecoration(
        hintText: 'Find a character...',
        hintStyle: const TextStyle(color: AppColors.mygrey),
        border: InputBorder.none,
      ),
      style: const TextStyle(
        color: AppColors.mygrey,
        fontSize: 18,
      ),
      onChanged: (searchedchracter) {
        addsearchedtoitem(searchedchracter);
      },
    );
  }

  void addsearchedtoitem(String searchedcharacter) {
    searchedForCharacters = allCharacters
        ?.where((result) =>
            result.name.toLowerCase().startsWith(searchedcharacter.toLowerCase()))
        .toList();
    setState(() {});
  }

  List<Widget> _buildAppBarActions() {
    if (_isSearching) {
      return [
        IconButton(
          onPressed: () {
            _clearsearch();
            Navigator.pop(context);
          },
          icon: const Icon(Icons.clear, color: AppColors.mygrey),
        )
      ];
    } else {
      return [
        IconButton(
          onPressed: _startsearch,
          icon: const Icon(Icons.search, color: AppColors.mygrey),
        )
      ];
    }
  }

  void _startsearch() {
    ModalRoute.of(context)!
        .addLocalHistoryEntry(LocalHistoryEntry(onRemove: _stopsearch));
    setState(() {
      _isSearching = true;
    });
  }

  void _stopsearch() {
    _clearsearch();
    setState(() {
      _isSearching = false;
    });
  }

  void _clearsearch() {
    setState(() {
      _searchTextController.clear();
    });
  }

  Widget buildBlocWidget() {
    return BlocBuilder<CharactersCubit, CharactersState>(
      builder: (context, state) {
        if (state is CharactersLoaded) {
          allCharacters = state.characters;
          return buildLoadedListWidget();
        } else {
          return showLoadingIndicator();
        }
      },
    );
  }

  Widget showLoadingIndicator() {
    return const Center(
      child: CircularProgressIndicator(
        color: AppColors.mygreen,
      ),
    );
  }

  Widget buildLoadedListWidget() {
    return Container(
      color: AppColors.myblack,
      child: buildCharacterList(),
    );
  }

  Widget buildCharacterList() {
    final List<Result>? displayList;

    if (_searchTextController.text.isNotEmpty) {
      if (searchedForCharacters != null && searchedForCharacters!.isNotEmpty) {
        displayList = searchedForCharacters;
      } else {
        return Container(
          color: AppColors.myblack,
          width: double.infinity,
          height: MediaQuery.of(context).size.height,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/No Data Animation.gif',
                  width: 200,
                  height: 200,
                ),
                const SizedBox(height: 20),
                const Text(
                  'No characters found!',
                  style: TextStyle(
                    color: AppColors.mygreen,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      }
    } else {
      displayList = allCharacters;
    }

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 2 / 3,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      physics: const BouncingScrollPhysics(),
      itemCount: displayList?.length ?? 0,
      padding: const EdgeInsets.all(8),
      itemBuilder: (ctx, index) {
        return CharacterItem(character: displayList![index]);
      },
    );
  }

  Widget _buildappbar() {
    return const Text(
      'Characters',
      style: TextStyle(
        color: AppColors.mygrey,
        fontWeight: FontWeight.bold,
        fontSize: 22,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.myblack,
      appBar: AppBar(
        backgroundColor: AppColors.mygreen,
        title: _isSearching ? buildSearchItem() : _buildappbar(),
        actions: _buildAppBarActions(),
      ),
      body: buildBlocWidget(),
    );
  }
}
