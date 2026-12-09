import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/navigation/presentation/controller/navigation_event.dart';
import 'package:movie_app/navigation/presentation/controller/navigation_state.dart';

class NavigationBloc extends Bloc<NavigationEvent,NavigationState>{
  NavigationBloc():super(NavigationState()){
    on<ChangeNavigationIndexEvent>((event, emit) {
      //emit(NavigationState.cop(currentIndex: event.index));
      emit(state.copyWith(
        currentIndex: event.index
      ));
    },);
}}