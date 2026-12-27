import 'package:cineplus/app/theme/app_colors.dart';
import 'package:cineplus/features/movie_detail/data/models/movie_detail_model.dart';
import 'package:flutter/material.dart';

class MovieDetailInfo extends StatelessWidget {
  final MovieDetailModel movie;
  final VoidCallback? onWatchTrailer;

  const MovieDetailInfo({super.key, required this.movie, this.onWatchTrailer});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final ratingOutOf5 = movie.voteAverage / 2;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Brick
          Text(movie.title, style: textTheme.headlineLarge),
          const SizedBox(height: 8),

          Row(
            children: [
              if (movie.releaseDate.isNotEmpty) ...[
                Text(
                  movie.releaseDate.split('-').first,
                  style: textTheme.bodySmall,
                ),
                const SizedBox(width: 12),
              ],
              if (movie.runtime > 0) ...[
                Text(_formatRuntime(movie.runtime), style: textTheme.bodySmall),
                const SizedBox(width: 12),
              ],
              _buildStarRating(ratingOutOf5),
              const SizedBox(width: 6),
              Text(
                '${movie.voteAverage.toStringAsFixed(1)}/10',
                style: textTheme.labelSmall,
              ),
            ],
          ),
          const SizedBox(height: 16),

          if (movie.genres.isNotEmpty) ...[
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: movie.genres.map((genre) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Text(
                    genre,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
          ],

          if (onWatchTrailer != null) ...[
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: onWatchTrailer,
                icon: const Icon(Icons.play_arrow_rounded),
                label: const Text('Watch Trailer'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],

          if (movie.overview.isNotEmpty) ...[
            Text('Storyline', style: textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(
              movie.overview,
              style: textTheme.bodyMedium?.copyWith(height: 1.5),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStarRating(double ratingOutOf5) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        IconData icon;
        if (index + 1 <= ratingOutOf5) {
          icon = Icons.star_rounded;
        } else if (index + 0.5 <= ratingOutOf5) {
          icon = Icons.star_half_rounded;
        } else {
          icon = Icons.star_outline_rounded;
        }
        return Icon(icon, color: AppColors.accentAmber, size: 16);
      }),
    );
  }

  String _formatRuntime(int minutes) {
    final hours = minutes ~/ 60;
    final mins = minutes % 60;
    if (hours == 0) return '${mins}m';
    return '${hours}h ${mins}m';
  }
}
