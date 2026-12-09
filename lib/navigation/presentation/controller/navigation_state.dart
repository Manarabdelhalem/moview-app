import 'package:equatable/equatable.dart';

class NavigationState extends Equatable{
  final int currentIndex;
  NavigationState({this.currentIndex = 0});
  NavigationState copyWith({
    final int? currentIndex
  }){
    return NavigationState(
      currentIndex: currentIndex ?? this.currentIndex
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [currentIndex];
}