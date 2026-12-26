import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';
import '../../utils/image_helper.dart';

class MoviePosterCard extends StatelessWidget {
  final String title;
  final String? posterPath;
  final double voteAverage;
  final VoidCallback onTap;
  final double width;

  const MoviePosterCard({
    super.key,
    required this.title,
    required this.posterPath,
    required this.voteAverage,
    required this.onTap,
    this.width = 140,
  });

  @override
  Widget build(BuildContext context) {
    final imageUrl = ImageHelper.getPosterUrl(posterPath);

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Poster Image + Rating Badge
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (imageUrl.isNotEmpty)
                      CachedNetworkImage(
                        imageUrl: imageUrl,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          color: AppColors.surface,
                          child: const Center(
                            child: SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ),
                        errorWidget: (context, url, error) => _buildFallback(),
                      )
                    else
                      _buildFallback(),

                    // Rating Badge (Top-Right)
                    if (voteAverage > 0)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.background.withValues(alpha: 0.85),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.star_rounded,
                                color: AppColors.accentAmber,
                                size: 12,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                voteAverage.toStringAsFixed(1),
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),

            // Movie Title
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFallback() {
    return Container(
      color: AppColors.surface,
      child: const Center(
        child: Icon(
          Icons.movie_outlined,
          color: AppColors.textSecondary,
          size: 36,
        ),
      ),
    );
  }
}
