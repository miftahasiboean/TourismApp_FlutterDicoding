import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_api/data/api/api_service.dart';
import 'package:flutter_api/data/model/toursim_detail_response.dart';
import 'package:flutter_api/data/model/toursim_list_response.dart';
import 'package:flutter_api/screen/detail/body_of_detail_screen_widget.dart';
import 'package:provider/provider.dart';
import 'package:flutter_api/data/model/tourism.dart';
import 'package:flutter_api/provider/detail/bookmark_icon_provider.dart';
import 'package:flutter_api/screen/detail/bookmark_icon_widget.dart';

class DetailScreen extends StatefulWidget {
  final int tourismId;

  const DetailScreen({super.key, required this.tourismId});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final Completer<Tourism> _completerTourism = Completer<Tourism>();
  late Future<TourismDetailResponse> _futureTourismDetail;

  @override
  void initState() {
    super.initState();
    _futureTourismDetail = ApiService().getTourismDetail(widget.tourismId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tourism Detail"),
        actions: [
          // todo-03-bookmark-08: add BookmarkIconProvider to the list
          ChangeNotifierProvider(
            create: (context) => BookmarkIconProvider(),
            child: FutureBuilder(
              future: _completerTourism.future,
              builder: (context, snapshot) {
                return switch (snapshot.connectionState) {
                  ConnectionState.done => BookmarkIconWidget(
                    tourism: snapshot.data!,
                  ),
                  _ => const SizedBox(),
                };
              },
            ),
          ),
        ],
      ),
      body: FutureBuilder(
        future: _futureTourismDetail,
        builder: (context, snapshot) {
          switch (snapshot.connectionState) {
            case ConnectionState.waiting:
              return const Center(child: CircularProgressIndicator());
            case ConnectionState.done:
              if (snapshot.hasError) {
                return Center(child: Text(snapshot.error.toString()));
              }
              final tourismData = snapshot.data!.place;
              _completerTourism.complete(tourismData);
              return BodyOfDetailScreenWidget(tourism: tourismData);
            default:
              return SizedBox();
          }
        },
      ),
    );
  }
}
