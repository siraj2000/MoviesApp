class Movies {
  List<Datum> data;
  String path;
  int perPage;
  String nextCursor;
  String nextPageUrl;
  dynamic prevCursor;
  dynamic prevPageUrl;

  Movies({
    required this.data,
    required this.path,
    required this.perPage,
    required this.nextCursor,
    required this.nextPageUrl,
    required this.prevCursor,
    required this.prevPageUrl,
  });
}

class Datum {
  String id;
  int movieId;
  String originalTitle;
  String overview;
  double popularity;
  String posterPath;
  String backdropPath;
  String releaseDate;
  double voteAverage;
  int voteCount;
  int adult;
  dynamic createdAt;
  dynamic updatedAt;
  List<Cast> casts;

  Datum({
    required this.id,
    required this.movieId,
    required this.originalTitle,

    required this.overview,
    required this.popularity,
    required this.posterPath,
    required this.backdropPath,
    required this.releaseDate,
    required this.voteAverage,
    required this.voteCount,
    required this.adult,
    required this.createdAt,
    required this.updatedAt,
    required this.casts,
  });
}

class Cast {
  String id;
  int movieId;
  String name;
  String originalName;
  String popularity;
  String profilePath;
  String character;
  dynamic createdAt;
  dynamic updatedAt;

  Cast({
    required this.id,
    required this.movieId,
    required this.name,
    required this.originalName,
    required this.popularity,
    required this.profilePath,
    required this.character,
    required this.createdAt,
    required this.updatedAt,
  });
}
