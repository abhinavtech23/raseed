/// Firestore collection and document path constants
class FirestorePaths {
  FirestorePaths._();

  static const String usersCollection = 'users';

  static String userDoc(String uid) => '$usersCollection/$uid';
}
