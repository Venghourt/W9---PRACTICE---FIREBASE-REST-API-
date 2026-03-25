import 'dart:math';

import 'package:week9practice/data/repositories/artists/artist_repository.dart';
import 'package:week9practice/model/artists/artist.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../dtos/artist_dto.dart';

class ArtistRepositoryFirebase extends ArtistRepository {
  final Uri artistsUri = Uri.https(
    'w9-database-11f1c-default-rtdb.asia-southeast1.firebasedatabase.app',
    '/artists.json',
  );
  @override
  Future<Artist>? fetchArtistById(String id) {
    // TODO: implement fetchArtistById
    throw UnimplementedError();
  }

  @override
  Future<List<Artist>> fetchArtists() async {
    final http.Response response = await http.get(artistsUri);

    if (response.statusCode == 200) {
      Map<String, dynamic> artistJson = json.decode(response.body);

      return artistJson.entries.map((entry) {
        return ArtistDto.fromJson(
          entry.key,
          Map<String, dynamic>.from(entry.value),
        );
      }).toList();
    } else {
      throw Exception('failed to load artists');
    }
  }
}
