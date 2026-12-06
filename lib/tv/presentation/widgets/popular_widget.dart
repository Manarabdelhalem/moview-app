import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/network/api-constance.dart';
import 'package:movie_app/core/utils/enums.dart';
import 'package:movie_app/movies/domain/entities/movie_details.dart';
import 'package:movie_app/tv/presentation/controllers/tv_bloc.dart';
import 'package:movie_app/tv/presentation/controllers/tv_state.dart';
import 'package:movie_app/tv/presentation/screens/dummy.dart';
import 'package:shimmer/shimmer.dart';

class PopularWidget extends StatelessWidget {
  const PopularWidget({super.key});



  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TvBloc,TvState>(
     builder: (context, state) {
       switch(state.popularTvState){
        case RequestState.isError:
        return Text(state.popularTvErrorMessage);
        case RequestState.isLoading:
        return CircularProgressIndicator();
        case RequestState.isLoaded:
        return SizedBox(
        height: 170.0,
        child: ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  scrollDirection: Axis.horizontal,
                  itemCount:state.popularTvList.length ,
                  itemBuilder: (context,index){
                  
                  return Container(
        padding: const EdgeInsets.only(right: 8.0),                  decoration: BoxDecoration(
                      color: Colors.grey[850],
                      borderRadius: BorderRadius.circular(8.0),
                    ),
            child: ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(8.0)),
      
              child: CachedNetworkImage(
                width: 120.0,
                height: 170.0,
                fit: BoxFit.cover,
               
               imageUrl:'${ApiConstance.baseImageUrl}${state.popularTvList[index].backdropPath}',
              placeholder: (context, url) {
                return Shimmer.fromColors(
                                      baseColor: Colors.grey[850]!,
                                      highlightColor: Colors.grey[800]!,
                                      child: Container(
                                        height: 170.0,
                                        width: 120.0,
                                        decoration: BoxDecoration(
                                          color: Colors.grey[850],
                                          borderRadius: BorderRadius.circular(8.0),
                                        ),
                                      ),
                                    );
              },
              ),
            ),
            
                  );
            
                }),
      );
       }
     },
    );
  }
}