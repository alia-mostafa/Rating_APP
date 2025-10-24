import 'firebase_options.dart'; 
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_breaking/app_router.dart';
import 'package:flutter_breaking/data/web/characters_web.dart';
import 'package:flutter_breaking/data/repos/character_rebo.dart';
import 'package:flutter_breaking/business_logic/cubit/characters_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final appRouter = AppRouter(); 

  runApp(
    BlocProvider(
      create: (_) => CharactersCubit(CharacterRepository(CharactersWeb()))..getAllCharacters(),
      child: APPBreaking(appRouter: appRouter),
    ),
  );
}

class APPBreaking extends StatelessWidget {
  final AppRouter appRouter;

  const APPBreaking({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateRoute: appRouter.onGenerateRoute,
      initialRoute: '/splashscreen',
    );
  }
}
