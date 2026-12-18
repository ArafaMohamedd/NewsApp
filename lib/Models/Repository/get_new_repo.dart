import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_app/Models/Data/get_new_model.dart';

// Read at build time: flutter run --dart-define=NEWS_API_KEY=your_key
const _newsApiKey = String.fromEnvironment('NEWS_API_KEY');

class GetNewsRepo {
  Future<GetNewsModel?> getNews() async {
    try {
      var response = await http.get(
        Uri.parse(
            "https://newsapi.org/v2/everything?q=messi&from=2023-07-27&sortBy=publishedAt&apiKey=$_newsApiKey"),
      );
      var decodedResponse = jsonDecode(response.body);
      if (response.statusCode == 200) {
        GetNewsModel myResponse = GetNewsModel.fromJson(decodedResponse);
        return myResponse;
      } else {
        return null;
      }
    } catch (error) {
      return null;
    }
  }
}
