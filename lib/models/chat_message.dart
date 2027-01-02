enum ChatType {
  text,
  photo,
  photos,
  reel,
  timestamp,
  invite,
  accepted,
  rejected,
  callStarted,
  callEnded,
  audioStarted,
  audioEnded,
}

class ChatMessage {
  const ChatMessage(
    this.type, {
    this.isMine = false,
    this.text = '',
    this.quote,
    this.images = const [],
    this.user = '',
    this.userImage = '',
    this.duration = '',
    this.verified = false,
    this.reaction,
    this.showAvatar = false,
    this.replyTo,
    this.time = '10:42 AM',
    this.reason,
  });

  final ChatType type;
  final bool isMine;
  final String text; // message, timestamp or call time
  final String? quote; // set when the message is a reply
  final List<String> images;
  final String user;
  final String userImage;
  final String duration;
  final bool verified;
  final String? reaction;
  final bool showAvatar;
  final ChatMessage? replyTo;
  final String time; // shown on top of the long-press menu
  final String? reason; // custom pulse rejection text
}
