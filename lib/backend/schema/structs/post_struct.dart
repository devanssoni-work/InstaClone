// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PostStruct extends FFFirebaseStruct {
  PostStruct({
    String? image,
    String? username,
    int? likes,
    int? shares,
    int? comments,
    String? postdescription,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _image = image,
        _username = username,
        _likes = likes,
        _shares = shares,
        _comments = comments,
        _postdescription = postdescription,
        super(firestoreUtilData);

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  // "username" field.
  String? _username;
  String get username => _username ?? '';
  set username(String? val) => _username = val;

  bool hasUsername() => _username != null;

  // "likes" field.
  int? _likes;
  int get likes => _likes ?? 0;
  set likes(int? val) => _likes = val;

  void incrementLikes(int amount) => likes = likes + amount;

  bool hasLikes() => _likes != null;

  // "shares" field.
  int? _shares;
  int get shares => _shares ?? 0;
  set shares(int? val) => _shares = val;

  void incrementShares(int amount) => shares = shares + amount;

  bool hasShares() => _shares != null;

  // "comments" field.
  int? _comments;
  int get comments => _comments ?? 0;
  set comments(int? val) => _comments = val;

  void incrementComments(int amount) => comments = comments + amount;

  bool hasComments() => _comments != null;

  // "postdescription" field.
  String? _postdescription;
  String get postdescription => _postdescription ?? '';
  set postdescription(String? val) => _postdescription = val;

  bool hasPostdescription() => _postdescription != null;

  static PostStruct fromMap(Map<String, dynamic> data) => PostStruct(
        image: data['image'] as String?,
        username: data['username'] as String?,
        likes: castToType<int>(data['likes']),
        shares: castToType<int>(data['shares']),
        comments: castToType<int>(data['comments']),
        postdescription: data['postdescription'] as String?,
      );

  static PostStruct? maybeFromMap(dynamic data) =>
      data is Map ? PostStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'image': _image,
        'username': _username,
        'likes': _likes,
        'shares': _shares,
        'comments': _comments,
        'postdescription': _postdescription,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
        'username': serializeParam(
          _username,
          ParamType.String,
        ),
        'likes': serializeParam(
          _likes,
          ParamType.int,
        ),
        'shares': serializeParam(
          _shares,
          ParamType.int,
        ),
        'comments': serializeParam(
          _comments,
          ParamType.int,
        ),
        'postdescription': serializeParam(
          _postdescription,
          ParamType.String,
        ),
      }.withoutNulls;

  static PostStruct fromSerializableMap(Map<String, dynamic> data) =>
      PostStruct(
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
        username: deserializeParam(
          data['username'],
          ParamType.String,
          false,
        ),
        likes: deserializeParam(
          data['likes'],
          ParamType.int,
          false,
        ),
        shares: deserializeParam(
          data['shares'],
          ParamType.int,
          false,
        ),
        comments: deserializeParam(
          data['comments'],
          ParamType.int,
          false,
        ),
        postdescription: deserializeParam(
          data['postdescription'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'PostStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PostStruct &&
        image == other.image &&
        username == other.username &&
        likes == other.likes &&
        shares == other.shares &&
        comments == other.comments &&
        postdescription == other.postdescription;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([image, username, likes, shares, comments, postdescription]);
}

PostStruct createPostStruct({
  String? image,
  String? username,
  int? likes,
  int? shares,
  int? comments,
  String? postdescription,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    PostStruct(
      image: image,
      username: username,
      likes: likes,
      shares: shares,
      comments: comments,
      postdescription: postdescription,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

PostStruct? updatePostStruct(
  PostStruct? post, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    post
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addPostStructData(
  Map<String, dynamic> firestoreData,
  PostStruct? post,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (post == null) {
    return;
  }
  if (post.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue && post.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final postData = getPostFirestoreData(post, forFieldValue);
  final nestedData = postData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = post.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getPostFirestoreData(
  PostStruct? post, [
  bool forFieldValue = false,
]) {
  if (post == null) {
    return {};
  }
  final firestoreData = mapToFirestore(post.toMap());

  // Add any Firestore field values
  post.firestoreUtilData.fieldValues.forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getPostListFirestoreData(
  List<PostStruct>? posts,
) =>
    posts?.map((e) => getPostFirestoreData(e, true)).toList() ?? [];
