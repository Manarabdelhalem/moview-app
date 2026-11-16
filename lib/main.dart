import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/movies/presentation/controllers/movies_bloc.dart';
import 'package:movie_app/movies/presentation/controllers/movies_event.dart';
import 'package:movie_app/movies/presentation/controllers/movies_state.dart';
import 'package:movie_app/movies/presentation/screens/movie_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        
      ),
     // home: MovieScreen()
     home: const MyHomePage(title: 'Flutter Demo Home Page')
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return BlocProvider(
      create: (BuildContext context) { 
     
        return MoviesBloc()..add(GetNowPlayingEvent());
       },
    child: BlocBuilder<MoviesBloc, MoviesState>(
      builder: (BuildContext context, state) {  
        print(state);
        return Scaffold();
      },
    )
    
    );
  }


}
