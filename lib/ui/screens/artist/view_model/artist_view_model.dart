import 'package:flutter/material.dart';
import 'package:week9practice/data/repositories/artists/artist_repository.dart';
import 'package:week9practice/model/artists/artist.dart';
import 'package:week9practice/ui/states/player_state.dart';
import 'package:week9practice/ui/utils/async_value.dart';

class ArtistViewModel extends ChangeNotifier {
  final ArtistRepository artistRepository;
  final PlayerState playerState;

  AsyncValue<List<Artist>> artistsValue = AsyncValue.loading();

  ArtistViewModel({required this.artistRepository, required this.playerState}) {
    playerState.addListener(notifyListeners);

    _init();
  }

  void fetchArtist() async {
    // 1- Loading state
    artistsValue = AsyncValue.loading();
    notifyListeners();

    try {
      // 2- Fetch is successfull
      List<Artist> songs = await artistRepository.fetchArtists();
      artistsValue = AsyncValue.success(songs);
    } catch (e) {
      // 3- Fetch is unsucessfull
      artistsValue = AsyncValue.error(e);
    }
    notifyListeners();
  }

  void _init() {
    fetchArtist();
  }

  @override
  void dispose() {
    playerState.removeListener(notifyListeners);
    super.dispose();
  }
}
