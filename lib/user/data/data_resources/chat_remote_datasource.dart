import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/message_model.dart';

class ChatRemoteDatasource {
  final FirebaseFirestore firestore;

  ChatRemoteDatasource(this.firestore);

 Future<void> sendMessage({
  required String chatId,
  required String userId,
  required String doctorId,
  required MessageModel message,
}) async {
  final chatRef = firestore
      .collection('chats')
      .doc(chatId);

  final messageRef = chatRef
      .collection('messages')
      .doc();

  final batch = firestore.batch();

  batch.set(
    chatRef,
    {
      'userId': userId,
      'doctorId': doctorId,
      'lastMessage': message.message,
      'lastMessageAt': Timestamp.fromDate(
        message.createdAt,
      ),
    },
    SetOptions(merge: true),
  );

  batch.set(
    messageRef,
    message.toMap(),
  );

  await batch.commit();
}




Stream<List<MessageModel>> getMessages({
  required String chatId,
}) {
  return firestore
      .collection('chats')
      .doc(chatId)
      .collection('messages')
      .orderBy('createdAt')
      .snapshots()
      .map((snapshot) {
        return snapshot.docs.map((doc) {
          return MessageModel.fromMap(
            doc.data(),
            doc.id,
          );
        }).toList();
      });
}




Stream<QuerySnapshot<Map<String, dynamic>>> getUserChats({
  required String userId,
}) {
  return firestore
      .collection('chats')
      .where('userId', isEqualTo: userId)
      .snapshots();
}

}