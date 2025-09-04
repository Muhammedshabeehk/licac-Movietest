import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart' ;
import 'package:meachinetest/data/network_api_service.dart';
import 'package:meachinetest/model/movies_listmodel.dart';
import 'package:meachinetest/model/movies_model.dart';

class MoviesDetailsViewModel extends ChangeNotifier {
  final apiService = NetworkApiService();

  MoviesModel movies = MoviesModel();

  bool loading = false;
  bool isError = false;
  String? errorMsg;
  // DateTime? date;
  // String? source;
  // String? destination;

  Future<void> getMovieDetails() async {
    try {
      // List<AvailableTripModel> redata = [];
      print("kk");
      var uri = Uri.https("www.omdbapi.com/?apikey=8447a46d&i=tt0848228&plot=full");
      Response response = await http.get(
        uri,
      );
      var result = await response.body;

      print("sucess");
      var json = jsonDecode(result);
      print("json:- $json");

      movies = MoviesModel.fromJson(json['data']);
      print("movies Details :- $movies");
      notifyListeners();
    } catch (e) {
      print("failure:- ${e.toString()}");
      loading = false;
      isError = true;
      errorMsg = e.toString();
      notifyListeners();
    }
  }
}
