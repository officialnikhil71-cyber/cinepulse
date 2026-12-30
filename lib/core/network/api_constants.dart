class ApiConstants {
  ApiConstants._();

  // Base URLs
  static const String baseUrl = 'https://api.themoviedb.org/3';
  static const String imageBaseUrl = 'https://image.tmdb.org/t/p';

  // Image Sizes
  static const String posterSize = '/w500';
  static const String backdropSize = '/w780';
  static const String profileSize = '/w185';

  // Home Endpoints
  static const String trendingMovies = '/trending/movie/day';
  static const String popularMovies = '/movie/popular';
  static const String topRatedMovies = '/movie/top_rated';
  static const String upcomingMovies = '/movie/upcoming';
  static const String genreList = '/genre/movie/list';

  // Search Endpoint
  static const String searchMovies = '/search/movie';

  // Movie Detail Dynamic Endpoints
  static String movieDetails(int movieId) => '/movie/$movieId';
  static String movieCredits(int movieId) => '/movie/$movieId/credits';
  static String movieVideos(int movieId) => '/movie/$movieId/videos';
  static String similarMovies(int movieId) => '/movie/$movieId/similar';
}
