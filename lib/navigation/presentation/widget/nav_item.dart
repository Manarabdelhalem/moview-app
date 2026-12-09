import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/navigation/presentation/controller/navigation_bloc.dart';
import 'package:movie_app/navigation/presentation/controller/navigation_event.dart';

class NavItem extends StatelessWidget {
 const  NavItem({super.key,required this.index,required this.currentIndex,required this.icon});
  final int index;
  final int currentIndex;
  final IconData icon;
  
  @override
  Widget build(BuildContext context) {
    final isSelected = index == currentIndex;
    return InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
         
          context.read<NavigationBloc>().add(
            ChangeNavigationIndexEvent(index),
          );
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: isSelected
                ? Colors.white.withOpacity(0.12)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            icon,
            color: isSelected ? Colors.white : Colors.grey,
            size: 23,
          ),
        ),
      );
     
   
  }
}