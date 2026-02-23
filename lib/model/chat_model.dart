class ChatModel {
  final String name;
  final String lastMassage;
  final String time;
  final String imageURL;
  final bool isRead;
  final bool isMute;

  ChatModel({
    required this.name,
    required this.lastMassage,
    required this.time,
    required this.imageURL,
    this.isRead = false,
    this.isMute=false,

  });
}
