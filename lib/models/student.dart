import 'package:cloud_firestore/cloud_firestore.dart';

class Student {
  final String id; // Firestore document id
  final String name;
  final String studentId;
  final String email;
  final String course;
  final int age;

  Student({
    required this.id,
    required this.name,
    required this.studentId,
    required this.email,
    required this.course,
    required this.age,
  });

  factory Student.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    return Student(
      id: doc.id,
      name: data['name'] ?? '',
      studentId: data['studentId'] ?? '',
      email: data['email'] ?? '',
      course: data['course'] ?? '',
      age: (data['age'] ?? 0) is int
          ? data['age'] as int
          : int.tryParse(data['age'].toString()) ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'studentId': studentId,
      'email': email,
      'course': course,
      'age': age,
    };
  }
}

