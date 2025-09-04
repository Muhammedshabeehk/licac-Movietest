import 'package:flutter/cupertino.dart';
import 'package:meachinetest/data/network_api_service.dart';
import 'package:meachinetest/model/movies_listmodel.dart';
import 'package:meachinetest/model/movies_model.dart';

class SearchMoviesViewModel extends ChangeNotifier {
  final apiService = NetworkApiService();

  MoviesListModel movies =MoviesListModel();




  bool loading = false;
  bool isError = false;
  String? errorMsg;
  // DateTime? date;
  // String? source;
  // String? destination;


    Future<void> getMovies({
     String? movieName,
    String? page,
  }) async {
    try {
      // List<AvailableTripModel> redata = [];
      var result = await apiService.getGetApiResponse(
        'i=tt3896198&apikey=8447a46d&s=$movieName&page=$page',
      );
      // var json = jsonDecode(result);
      if (result['status'] == false) {
        throw result['message'];
      }

      movies= MoviesListModel.fromJson(result['data']);
      notifyListeners();

    } catch (e) {
      loading = false;
      isError = true;
      errorMsg = e.toString();
      notifyListeners();
    }
  }
}
