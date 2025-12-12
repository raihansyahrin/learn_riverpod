import 'package:learn_riverpod/data/model/joke_model.dart';
import 'package:dio/dio.dart';

final Dio dio = Dio();

Future<JokeModel> fetchRandomJoke() async {
  // Fetching a random joke from a public API
  final response = await dio.get<Map<String, Object?>>(
    'https://official-joke-api.appspot.com/random_joke',
  );

  return JokeModel.fromJson(response.data!);
}
