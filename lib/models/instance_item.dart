/*
 Plain data for one "instance" (a photo a friend just shared). It has the
 friend's profile picture and the picture they posted. The Message screen
 shows a list of these piled up in the bottom right corner. Both values can be
 an asset path or an http URL, so an API can fill them later.
*/
class InstanceItem {
  const InstanceItem({
    required this.id,
    required this.profileImage,
    required this.postImage,
  });

  final String id;
  final String profileImage;
  final String postImage;
}
