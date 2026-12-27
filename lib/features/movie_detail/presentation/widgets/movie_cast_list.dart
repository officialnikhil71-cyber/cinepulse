import 'package:cached_network_image/cached_network_image.dart';
import 'package:cineplus/app/theme/app_colors.dart';
import 'package:cineplus/core/utils/image_helper.dart';
import 'package:cineplus/features/movie_detail/data/models/cast_model.dart';
import 'package:flutter/material.dart';

class MovieCastList extends StatelessWidget {
  final List<CastModel> cast;
  const MovieCastList({super.key, required this.cast});

  @override
  Widget build(BuildContext context) {
    if (cast.isEmpty) return const SizedBox.shrink();

    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text('Cast', style: textTheme.headlineMedium),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 160,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: cast.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final member = cast[index];
              final profileUrl = ImageHelper.getProfileUrl(member.profilePath);

              return SizedBox(
                width: 84,
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: SizedBox(
                        width: 84,
                        height: 100,
                        child: profileUrl.isNotEmpty
                            ? CachedNetworkImage(
                                imageUrl: profileUrl,
                                fit: BoxFit.cover,
                                placeholder: (context, url) =>
                                    Container(color: AppColors.surface),
                                errorWidget: (context, url, error) =>
                                    _buildFallback(),
                              )
                            : _buildFallback(),
                      ),
                    ),
                    const SizedBox(height: 6),

                    Text(
                      member.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: textTheme.titleMedium?.copyWith(fontSize: 12),
                    ),

                    if (member.character.isNotEmpty)
                      Text(
                        member.character,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: textTheme.bodySmall,
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFallback() {
    return Container(
      color: AppColors.surface,
      child: const Center(
        child: Icon(
          Icons.person_outline_rounded,
          color: AppColors.textSecondary,
          size: 32,
        ),
      ),
    );
  }
}
