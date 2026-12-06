import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/services/service_locator.dart';
import 'package:movie_app/core/utils/dummy.dart';
import 'package:movie_app/movies/domain/entities/movie_details.dart';
import 'package:movie_app/tv/presentation/controllers/tv_bloc.dart';
import 'package:movie_app/tv/presentation/controllers/tv_event.dart';
import 'package:movie_app/tv/presentation/widgets/on_air_widget.dart';
import 'package:movie_app/tv/presentation/widgets/popular_widget.dart';
import 'package:movie_app/tv/presentation/widgets/top_rated_widget.dart';

class TvScreen extends StatelessWidget {
  const TvScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TvBloc>(
      create: (context) => sl<TvBloc>()
        ..add(GetOnAirEvent())
        ..add(GetPopularTvEvent())
        ..add(GetTopRatedTvEvent()),

      child: Scaffold(
        backgroundColor: Colors.grey[850],
        body: SingleChildScrollView(
          child: Column(
            children: [
              OnAirWidget(),
          Container(
                color: Colors.grey[850],
                margin: const EdgeInsets.fromLTRB(16.0, 24.0, 16.0, 8.0),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Popular', style: TextStyle(color: Colors.white)),
                    InkWell(
                      onTap: () {},
                      child: Row(
                        children: [
                          Text(
                            'See More',
                            style: TextStyle(color: Colors.white),
                          ),
                          Icon(Icons.arrow_forward_ios, color: Colors.white),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              PopularWidget(),
              Container(
                color: Colors.grey[850],
                margin: const EdgeInsets.fromLTRB(16.0, 24.0, 16.0, 8.0),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Top Rated', style: TextStyle(color: Colors.white)),
                    InkWell(
                      onTap: () {},
                      child: Row(
                        children: [
                          Text(
                            'See More',
                            style: TextStyle(color: Colors.white),
                          ),
                          Icon(Icons.arrow_forward_ios, color: Colors.white),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              TopRatedWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
