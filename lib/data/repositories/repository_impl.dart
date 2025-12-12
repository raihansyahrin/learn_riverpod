import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:learn_riverpod/data/datasources/remote/remote_datasources.dart';
import 'package:learn_riverpod/data/model/joke_model.dart';

final randomJokeProvider = FutureProvider<JokeModel>((ref) async {
  // Using the fetchRandomJoke function to get a random joke
  return fetchRandomJoke();
});
