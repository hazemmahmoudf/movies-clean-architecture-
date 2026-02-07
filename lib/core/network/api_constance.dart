class ApiConstance {
  static const String baseUrl = 'https://api.themoviedb.org/3';
  static const String apiKey = 'c69496745007a0cea96cebbf0c8f00b9';
  static const String nowPlayingMoviesPath = '$baseUrl/movie/now_playing?api_key=$apiKey';
  static const String popularMoviesPath = '$baseUrl/movie/popular?api_key=$apiKey';
  static const String topRatedMoviesPath = '$baseUrl/movie/top_rated?api_key=$apiKey';
  static const String baseImageUrl='https://image.tmdb.org/t/p/w500';
//   concat
  static  String imageUrl(String path)=>'$baseImageUrl$path';


}