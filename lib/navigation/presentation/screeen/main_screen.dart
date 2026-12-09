import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/services/service_locator.dart';
import 'package:movie_app/navigation/presentation/controller/navigation_bloc.dart';
import 'package:movie_app/navigation/presentation/controller/navigation_event.dart';
import 'package:movie_app/navigation/presentation/widget/main_view.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<NavigationBloc>(),
      child: const MainView(),
    );
  }
}