import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_breaking/constants/strings.dart';
import 'package:flutter_breaking/data/model/characters.dart';
import 'package:flutter_breaking/data/web/characters_web.dart';
import 'package:flutter_breaking/data/repos/character_rebo.dart';
import 'package:flutter_breaking/presentation/screens/login_screan.dart';
import 'package:flutter_breaking/presentation/screens/splach_screan.dart';
import 'package:flutter_breaking/presentation/screens/register_screan.dart';
import 'package:flutter_breaking/business_logic/cubit/characters_cubit.dart';
import 'package:flutter_breaking/presentation/screens/characters_screen.dart';
import 'package:flutter_breaking/presentation/screens/characters_details.dart';
class AppRouter {
  late CharacterRepository characterRepository;
  late CharactersCubit characterCubit;
  AppRouter() {
    characterRepository = CharacterRepository(CharactersWeb());
    characterCubit = CharactersCubit(characterRepository);
  }


  Route? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case charactersroute:
        return MaterialPageRoute(builder: (_) => BlocProvider(
          create: (BuildContext context) => CharactersCubit(characterRepository),
          child: const CharactersScreen(),
        ));
        case '/splashscreen':
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
        );
      case '/register':
        return MaterialPageRoute(
          builder: (_) => const RegisterScreen(),
        );
      case '/login':
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        );
      case characterdetailsroute:
        final character = settings.arguments as Result;
        return MaterialPageRoute(builder: (_) => CharacterDetailsScreen(character: character,));
    }

  }
}