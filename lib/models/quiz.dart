import 'player.dart';

class Quiz {
  final String id;
  final List<Player> players = [];

  Quiz(this.id);

  void addOrUpdatePlayer(Player player) {
    final existingIndex = players.indexWhere((p) => p.id == player.id);
    if (existingIndex != -1) {
      players[existingIndex] = player;
    } else {
      players.add(player);
    }
  }
}