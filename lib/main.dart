import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tickets/features/data/di.dart';

import 'firebase_option.dart';

// Auth
import 'features/presentation/auth/bloc/auth_bloc.dart';
import 'features/presentation/auth/UI/auth_gate.dart';

// Home
import 'features/presentation/home/bloc/home_bloc.dart';
import 'features/presentation/home/bloc/home_event.dart';

// Data + Domain
import 'features/domain/usecases/get_movies.dart';

// Router
import 'routes/app_router.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Use the repository that DataModule already created for you
  final getMovies = GetMovies(DataModule.movieRepository);


  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => HomeBloc(getMovies: getMovies)..add(LoadMoviesEvent()),
        ),
        BlocProvider(create: (_) => AuthBloc()..add(AuthStarted())),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MovieTicket',
      home: const AuthGate(),
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
