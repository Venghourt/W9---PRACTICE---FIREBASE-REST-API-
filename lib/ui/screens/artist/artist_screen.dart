import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:week9practice/ui/states/player_state.dart';
import 'view_model/artist_view_model.dart';
import '../../../data/repositories/artists/artist_repository.dart';
import 'widgets/artist_content.dart';

class ArtistScreen extends StatelessWidget {
  const ArtistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ArtistViewModel(
        artistRepository: context.read<ArtistRepository>(),
        playerState: context.read<PlayerState>(),
      ),
      child: ArtistContent(),
    );
  }
}
