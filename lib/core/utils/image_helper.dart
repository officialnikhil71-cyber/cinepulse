
import '../network/api_constants.dart';

class ImageHelper {
  ImageHelper._(); 

  /// Returns full poster URL or empty string if path is null/empty.
  static String getPosterUrl(String? path) {
    if (path == null || path.trim().isEmpty) return '';

    return '${ApiConstants.imageBaseUrl}${ApiConstants.posterSize}$path';
  }

  /// Returns full backdrop URL or empty string if path is null/empty.
  static String getBackdropUrl(String? path) {
    if (path == null || path.trim().isEmpty) return '';

    return '${ApiConstants.imageBaseUrl}${ApiConstants.backdropSize}$path';
  }

  /// Returns full cast/crew profile URL or empty string if path is null/empty.
  static String getProfileUrl(String? path) {
    if (path == null || path.trim().isEmpty) return '';

    return '${ApiConstants.imageBaseUrl}${ApiConstants.profileSize}$path';
  }
}
