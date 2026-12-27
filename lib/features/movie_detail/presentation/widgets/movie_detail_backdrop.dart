import 'package:cached_network_image/cached_network_image.dart';
import 'package:cineplus/app/theme/app_colors.dart';
import 'package:cineplus/core/utils/image_helper.dart';
import 'package:flutter/material.dart';

class MovieDetailBackdrop extends StatelessWidget {
  final String? backdropPath;

  const MovieDetailBackdrop({super.key, required this.backdropPath});

  @override
  Widget build(BuildContext context) {
    final imageUrl = ImageHelper.getBackdropUrl(backdropPath);

    return SizedBox(
      height: 300,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (imageUrl.isNotEmpty)
            CachedNetworkImage(
              imageUrl: imageUrl,
              fit: BoxFit.cover,
              placeholder: (context, url) =>
                  Container(color: AppColors.surface),
              errorWidget: (context, url, error) => _buildFallback(),
            )
          else
            _buildFallback(),

          const DecoratedBox(
            decoration: BoxDecoration(gradient: AppColors.backdropFade),
          ),

          Positioned(
            top: MediaQuery.of(context).padding.top + 8,
            left: 16,
            child: CircleAvatar(
              backgroundColor: AppColors.background.withValues(alpha: 0.6),            
              child: IconButton(
                icon: const Icon(
                  Icons.arrow_back_rounded,
                  color: AppColors.textPrimary,
                ),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // for the icon without data 
  Widget _buildFallback() {
    return Container(
      color: AppColors.surface,
      child: const Center(
        child: Icon(
          Icons.movie_outlined,
          color: AppColors.textSecondary,
          size: 48,
        ),
      ),
    );
  }
}
