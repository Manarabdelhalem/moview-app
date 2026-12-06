import 'package:animate_do/animate_do.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/network/api-constance.dart';
import 'package:movie_app/core/utils/enums.dart';
import 'package:movie_app/tv/presentation/controllers/tv_bloc.dart';
import 'package:movie_app/tv/presentation/controllers/tv_event.dart';
import 'package:movie_app/tv/presentation/controllers/tv_state.dart';
import 'package:movie_app/tv/presentation/screens/dummy.dart';

class OnAirWidget extends StatelessWidget {
  const OnAirWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TvBloc,TvState>(
      builder: (context, state) {
        switch(state.onAirTvState){
          case RequestState.isLoading:
          return Center(
            child: CircularProgressIndicator(),
          );
          case RequestState.isError:
          return Center(
            child: Text(state.onAirTvErrorMessage),
          );
          case RequestState.isLoaded:
          return CarouselSlider(
        items: state.onAirTvList.map((e){
        return FadeIn(
          duration: const Duration(milliseconds: 500),
          child: Stack(
            children: [
              ShaderMask(
                     shaderCallback: (rect) {
                   return const LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                       
                                        // fromLTRB
                                        
                                        Colors.black,
                                        Colors.black,
                                        Colors.black,
                                        Colors.grey,
                                      ],
                                      stops: [0, 0.3, 0.5, 1],
                                    ).createShader(
                                      Rect.fromLTRB(0, 0, rect.width, rect.height),
                                    );
                                  },
                                  blendMode: BlendMode.dstIn,
                                  child: CachedNetworkImage(
                                    height: 560.0,
                                    imageUrl: '${ApiConstance.baseImageUrl}${e.backdropPath}',
                                    fit: BoxFit.cover,
                                  ),
                                ),
              
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                            Icon(Icons.circle,
                            color: Colors.redAccent,
                            ),
                            Text("ON THE AIR",style: TextStyle(
                              color: Colors.white
                            ),)
                          ]),
                  ),
                  Padding(
                                        padding: const EdgeInsets.only(bottom: 16.0),
                                        child: Text(
                                          e.name!,
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 24,
                                          ),
                                        ),
                                      )
                ],
              )
            ],
          ),
        );
      }).toList(), options: CarouselOptions(
  height: 400.0,
  viewportFraction: 1.0,
  scrollDirection: Axis.horizontal,
  enableInfiniteScroll: true,
  pageSnapping: true,
));
        }
      } ,
      
    );
  }
}