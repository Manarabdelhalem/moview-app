import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/movies/presentation/screens/movies_screen.dart';
import 'package:movie_app/navigation/presentation/controller/navigation_bloc.dart';
import 'package:movie_app/navigation/presentation/controller/navigation_event.dart';
import 'package:movie_app/navigation/presentation/controller/navigation_state.dart';
import 'package:movie_app/navigation/presentation/widget/custom_nav_bar.dart';
import 'package:movie_app/tv/presentation/screens/tv_screen.dart';

class MainView extends StatelessWidget {
  const MainView({super.key});
final List<Widget> screens= const [MainMoviesScreen(), TvScreen()];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationBloc,NavigationState>(
      builder: (context, state) {
        return Scaffold(
          body: IndexedStack(
            index: state.currentIndex,
            children: screens,
          ),
          bottomNavigationBar:CustomNavBar(currentIndex:state.currentIndex) ,

        );
      },
     
    );
  }
}