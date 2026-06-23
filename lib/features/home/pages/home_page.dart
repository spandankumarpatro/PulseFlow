import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../pulseflow/profile/providers/profile_stats_provider.dart';
import '../../../pulseflow/profile/providers/user_profile_provider.dart';
import '../../../pulseflow/recommendation/providers/recommendation_provider.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recommendations = ref.watch(recommendationProvider);
    final profile = ref.watch(userProfileProvider);
    final affinity = ref.watch(userAffinityProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('PulseFlow'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'PulseFlow Dashboard',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          profile.when(
            data: (user) {
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'User Profile',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text('Total Plays: ${user.totalPlays}'),
                      Text('Total Likes: ${user.totalLikes}'),
                      Text('Total Skips: ${user.totalSkips}'),
                    ],
                  ),
                ),
              );
            },
            loading: () =>
                const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text(e.toString()),
          ),

          const SizedBox(height: 20),

          affinity.when(
            data: (score) {
              return Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.auto_graph,
                  ),
                  title: const Text(
                    'Affinity Score',
                  ),
                  subtitle: Text(
                    '${score.toStringAsFixed(1)}%',
                  ),
                ),
              );
            },
            loading: () =>
                const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text(e.toString()),
          ),

          const SizedBox(height: 30),

          const Text(
            'Recommended For You',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

recommendations.when(
  data: (recommendations) {
    return Column(
      children: recommendations.map(
        (recommendation) {
          final track = recommendation.track;

          return Card(
            child: ListTile(
              leading: CircleAvatar(
                child: Text(
                  track.title[0],
                ),
              ),
              title: Text(
                track.title,
              ),
              subtitle: Text(
                '${track.artist} • ${track.genre}',
              ),
              trailing: Column(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  Text(
                    recommendation.score
                        .toStringAsFixed(0),
                  ),
                  const SizedBox(height: 4),
                  const Icon(
                    Icons.recommend,
                    size: 16,
                  ),
                ],
              ),
            ),
          );
        },
      ).toList(),
    );
  },
  loading: () =>
      const Center(
        child: CircularProgressIndicator(),
      ),
  error: (e, _) => Text(e.toString()),
),
          const SizedBox(height: 30),

          const Card(
            child: ListTile(
              leading: Icon(Icons.trending_up),
              title: Text('Trending Engine'),
              subtitle: Text(
                'Coming in next phase',
              ),
            ),
          ),

          const Card(
            child: ListTile(
              leading: Icon(Icons.psychology),
              title: Text('AI Recommendation Layer'),
              subtitle: Text(
                'Embeddings & semantic retrieval planned',
              ),
            ),
          ),
        ],
      ),
    );
  }
}