import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/cinema_model.dart';

class FirebaseCinemaDatasource {
  final FirebaseFirestore firestore;
  FirebaseCinemaDatasource(this.firestore);

  CollectionReference get _col => firestore.collection('cinemas');

  Future<List<CinemaModel>> getCinemas() async {
    final snap = await _col.get();
    return snap.docs.map((d) => CinemaModel.fromDoc(d)).toList();
  }

  Future<CinemaModel?> getCinemaById(String id) async {
    final doc = await _col.doc(id).get();
    if (!doc.exists) return null;
    return CinemaModel.fromDoc(doc);
  }

  Future<String> addCinema(CinemaModel c) async {
    final docRef = await _col.add(c.toMap());
    return docRef.id;
  }

  Future<void> updateCinema(CinemaModel c) => _col.doc(c.id).update(c.toMap());
  Future<void> deleteCinema(String id) => _col.doc(id).delete();

  // Rooms can be subcollection under cinema/{cinemaId}/rooms
  Future<List<RoomModel>> getRooms(String cinemaId) async {
    final snap = await _col.doc(cinemaId).collection('rooms').get();
    return snap.docs.map((d) => RoomModel.fromMap(d.id, d.data())).toList();
  }

  Future<void> addRoom(String cinemaId, RoomModel room) =>
      _col.doc(cinemaId).collection('rooms').add(room.toMap());
}
