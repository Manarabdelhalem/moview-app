import 'package:flutter/material.dart';
import 'package:movie_app/navigation/presentation/widget/nav_item.dart';

class CustomNavBar extends StatelessWidget {
  const CustomNavBar({super.key,required this.currentIndex});
final int currentIndex;
  @override
  Widget build(BuildContext context) {
    return 
      
         SizedBox(
          height: 70,
          width: 200,
           child: Align(
            alignment: Alignment.bottomCenter,
             child: Container(
              width: MediaQuery.sizeOf(context).width * 0.9,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF292834),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                mainAxisSize: MainAxisSize.min,
                children: [
                  NavItem(index: 0, currentIndex: currentIndex, icon: Icons.movie),
                  const SizedBox(width: 16),  
                  NavItem(index: 1, currentIndex: currentIndex, icon: Icons.tv),
                ],
              ),
                     
                   
                 ),
           ),
         );
  }
  }