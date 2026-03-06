class MessageModel {
  final String text;
  final String sender;
  final DateTime createdAt;

  MessageModel({
    required this.text,
    required this.sender,
    required this.createdAt,
  });

  factory MessageModel.fromMap(Map<String, dynamic> map) {
    return MessageModel(
      text: map['text'],
      sender: map['sender'],
      createdAt: DateTime.parse(map['createdAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "text": text,
      "sender": sender,
      "createdAt": createdAt.toIso8601String(),
    };
  }
}