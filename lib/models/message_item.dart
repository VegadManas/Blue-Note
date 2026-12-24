/*
 Plain data for the Message screen.
 MessageItem is one conversation row. The "tags" you asked for are simple
 fields and getters, so the screen never needs special code per row:
 kind        -> dm or group            (isGroup)
 unreadCount -> more than 0 = unread   (isUnread)
 isRequest   -> message request        (goes only to the Requests tab)
 belongsTo(category) says which tab shows the row:
 primary  -> everything that is not a request
 groups   -> groups that are not requests
 unread   -> unread items that are not requests
 requests -> requests only
 avatarImage is the profile picture of the row (asset path or http URL). It
 is required, so every row has a picture and it can be changed per row.
 Later an API response can be mapped into this class.
*/
enum MessageKind { dm, group }

enum MessageCategory { primary, groups, unread, requests }

class MessageItem {
  const MessageItem({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.avatarImage,
    this.kind = MessageKind.dm,
    this.isRequest = false,
    this.unreadCount = 0,
    this.showChevron = false,
  });

  final String id;
  final String name;
  final String lastMessage;
  final String time;
  final String avatarImage;
  final MessageKind kind;
  final bool isRequest;
  final int unreadCount;
  final bool showChevron;

  bool get isGroup => kind == MessageKind.group;
  bool get isUnread => unreadCount > 0;

  bool belongsTo(MessageCategory category) {
    switch (category) {
      case MessageCategory.primary:
        return !isRequest;
      case MessageCategory.groups:
        return isGroup && !isRequest;
      case MessageCategory.unread:
        return isUnread && !isRequest;
      case MessageCategory.requests:
        return isRequest;
    }
  }
}
