import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/movie_model.dart';

class FirebaseMovieDatasource {
  final FirebaseFirestore firestore;
  FirebaseMovieDatasource(this.firestore);
   CollectionReference get _collection => firestore.collection('movies'); 
  // final _collection = FirebaseFirestore.instance.collection('movies');

  Future<List<MovieModel>> getMovies({
    String? query,
    String? cinemaId,
    String? status,
  }) async {
    Query q = _collection;

    if (query != null && query.isNotEmpty) {
      q = q
          .where('title', isGreaterThanOrEqualTo: query)
          .where('title', isLessThanOrEqualTo: query + '\uf8ff');
    }

    if (cinemaId != null && cinemaId.isNotEmpty) {
      q = q.where('cinemaId', isEqualTo: cinemaId);
    }

    if (status != null && status.isNotEmpty) {
      q = q.where('status', isEqualTo: status);
    }

    final snapshot = await q.get();
    return snapshot.docs.map((doc) => MovieModel.fromDoc(doc)).toList();
  }

  Future<MovieModel?> getMovieById(String id) async {
    final doc = await _collection.doc(id).get();
    if (!doc.exists) return null;
    return MovieModel.fromDoc(doc);
  }

  Future<void> addMovie(MovieModel movie) async {
    await _collection.doc(movie.id).set(movie.toMap());
  }

  Future<void> updateMovie(MovieModel movie) async {
    await _collection.doc(movie.id).update(movie.toMap());
  }

  Future<void> deleteMovie(String id) async {
    await _collection.doc(id).delete();
  }
}
