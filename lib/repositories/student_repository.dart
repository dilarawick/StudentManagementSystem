import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../models/student.dart';

class StudentRepository extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  User? _user;
  User? get user => _user;

  bool _initialised = false;
  bool get isInitialised => _initialised;

  StudentRepository() {
    _auth.userChanges().listen((u) {
      _user = u;
      notifyListeners();
    });
  }

  Future<void> signInAnonymously() async {
    try {
      await _auth.signInAnonymously();
      _initialised = true;
      notifyListeners();
    } on FirebaseAuthException catch (e) {
      throw Exception('Auth error: ${e.message}');
    }
  }

  Stream<List<Student>> studentsStream() {
    return _db
        .collection('students')
        .orderBy('name')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Student.fromDoc(doc))
            .toList(growable: false));
  }

  Future<void> createStudent(Student student) async {
    await _db.collection('students').add(student.toMap());
  }

  Future<void> updateStudent(Student student) async {
    await _db.collection('students').doc(student.id).update(student.toMap());
  }

  Future<void> deleteStudent(String id) async {
    await _db.collection('students').doc(id).delete();
  }
}

