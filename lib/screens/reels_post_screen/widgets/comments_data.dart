/*
 Mock comments. Add, remove or change items in _mockComments.
 Each post gets its own copy, so a new comment or a like on one post does not
 show on the others. Everything resets when the app closes.
*/
import 'package:bluenote/models/post_comment.dart';

const _linnea = 'assets/images/profiles/profile_1.jpg';
const _kenji = 'assets/images/profiles/profile_2.jpg';

List<PostComment> _mockComments() => [
  PostComment(
    userName: 'linnea.v',
    avatar: _linnea,
    text: 'Thank you so much for sharing this!',
    likeCount: 15000,
    canTranslate: true,
  ),
  PostComment(
    userName: 'linnea.v',
    avatar: _linnea,
    text: 'Thank you so much for sharing this!',
    // Change to your sticker picture.
    image: 'assets/images/posts/post_10.jpg',
    likeCount: 55,
    canTranslate: true,
  ),
  PostComment(
    userName: 'linnea.v',
    avatar: _linnea,
    image: 'assets/images/posts/post_12.jpg',
    likeCount: 55,
    canTranslate: true,
  ),
  PostComment(
    userName: 'kenji.m',
    avatar: _kenji,
    text: 'The lighting in this frame is unreal.',
    likeCount: 55,
  ),
];

final _saved = <String, List<PostComment>>{};

/// The comment list of one post.
List<PostComment> commentsFor(String postId) =>
    _saved.putIfAbsent(postId, _mockComments);