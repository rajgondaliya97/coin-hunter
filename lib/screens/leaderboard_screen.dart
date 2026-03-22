import 'package:flutter/material.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data for global top scores
    final topScores = [
      {'name': 'CryptoKing', 'score': 12500},
      {'name': 'CoinMaster99', 'score': 11200},
      {'name': 'DiamondHands', 'score': 9800},
      {'name': 'HODLer', 'score': 8500},
      {'name': 'MoonWalker', 'score': 7600},
      {'name': 'WhaleAlert', 'score': 6400},
      {'name': 'DogeLover', 'score': 5200},
      {'name': 'Satoshi', 'score': 4800},
      {'name': 'BullRun', 'score': 3100},
      {'name': 'BearHunter', 'score': 2500},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF222831),
      appBar: AppBar(
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
        title: const Text(
          'Global Leaderboard',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: topScores.length,
        itemBuilder: (context, index) {
          final user = topScores[index];
          final rank = index + 1;
          
          Color rankColor;
          if (rank == 1) {
            rankColor = Colors.amber; // Gold
          } else if (rank == 2) {
            rankColor = Colors.grey.shade300; // Silver
          } else if (rank == 3) {
            rankColor = Colors.orange.shade300; // Bronze
          } else {
            rankColor = Colors.white;
          }

          return Card(
            color: Colors.black.withValues(alpha: 0.5),
            margin: const EdgeInsets.only(bottom: 12.0),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: rankColor,
                child: Text(
                  '#$rank',
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                user['name'] as String,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              trailing: Text(
                '${user['score']}',
                style: const TextStyle(
                  color: Colors.amber,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
