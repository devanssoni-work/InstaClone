// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ProfileStruct extends FFFirebaseStruct {
  ProfileStruct({
    String? profilepicture,
    String? username,
    String? name,
    String? bio,
    String? link,
    int? followers,
    int? following,
    int? posts,
    Gender? gender,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _profilepicture = profilepicture,
        _username = username,
        _name = name,
        _bio = bio,
        _link = link,
        _followers = followers,
        _following = following,
        _posts = posts,
        _gender = gender,
        super(firestoreUtilData);

  // "Profilepicture" field.
  String? _profilepicture;
  String get profilepicture => _profilepicture ?? '';
  set profilepicture(String? val) => _profilepicture = val;

  bool hasProfilepicture() => _profilepicture != null;

  // "username" field.
  String? _username;
  String get username => _username ?? '';
  set username(String? val) => _username = val;

  bool hasUsername() => _username != null;

  // "Name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "Bio" field.
  String? _bio;
  String get bio => _bio ?? '';
  set bio(String? val) => _bio = val;

  bool hasBio() => _bio != null;

  // "Link" field.
  String? _link;
  String get link => _link ?? '';
  set link(String? val) => _link = val;

  bool hasLink() => _link != null;

  // "Followers" field.
  int? _followers;
  int get followers => _followers ?? 0;
  set followers(int? val) => _followers = val;

  void incrementFollowers(int amount) => followers = followers + amount;

  bool hasFollowers() => _followers != null;

  // "Following" field.
  int? _following;
  int get following => _following ?? 0;
  set following(int? val) => _following = val;

  void incrementFollowing(int amount) => following = following + amount;

  bool hasFollowing() => _following != null;

  // "Posts" field.
  int? _posts;
  int get posts => _posts ?? 0;
  set posts(int? val) => _posts = val;

  void incrementPosts(int amount) => posts = posts + amount;

  bool hasPosts() => _posts != null;

  // "Gender" field.
  Gender? _gender;
  Gender? get gender => _gender;
  set gender(Gender? val) => _gender = val;

  bool hasGender() => _gender != null;

  static ProfileStruct fromMap(Map<String, dynamic> data) => ProfileStruct(
        profilepicture: data['Profilepicture'] as String?,
        username: data['username'] as String?,
        name: data['Name'] as String?,
        bio: data['Bio'] as String?,
        link: data['Link'] as String?,
        followers: castToType<int>(data['Followers']),
        following: castToType<int>(data['Following']),
        posts: castToType<int>(data['Posts']),
        gender: data['Gender'] is Gender
            ? data['Gender']
            : deserializeEnum<Gender>(data['Gender']),
      );

  static ProfileStruct? maybeFromMap(dynamic data) =>
      data is Map ? ProfileStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'Profilepicture': _profilepicture,
        'username': _username,
        'Name': _name,
        'Bio': _bio,
        'Link': _link,
        'Followers': _followers,
        'Following': _following,
        'Posts': _posts,
        'Gender': _gender?.serialize(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Profilepicture': serializeParam(
          _profilepicture,
          ParamType.String,
        ),
        'username': serializeParam(
          _username,
          ParamType.String,
        ),
        'Name': serializeParam(
          _name,
          ParamType.String,
        ),
        'Bio': serializeParam(
          _bio,
          ParamType.String,
        ),
        'Link': serializeParam(
          _link,
          ParamType.String,
        ),
        'Followers': serializeParam(
          _followers,
          ParamType.int,
        ),
        'Following': serializeParam(
          _following,
          ParamType.int,
        ),
        'Posts': serializeParam(
          _posts,
          ParamType.int,
        ),
        'Gender': serializeParam(
          _gender,
          ParamType.Enum,
        ),
      }.withoutNulls;

  static ProfileStruct fromSerializableMap(Map<String, dynamic> data) =>
      ProfileStruct(
        profilepicture: deserializeParam(
          data['Profilepicture'],
          ParamType.String,
          false,
        ),
        username: deserializeParam(
          data['username'],
          ParamType.String,
          false,
        ),
        name: deserializeParam(
          data['Name'],
          ParamType.String,
          false,
        ),
        bio: deserializeParam(
          data['Bio'],
          ParamType.String,
          false,
        ),
        link: deserializeParam(
          data['Link'],
          ParamType.String,
          false,
        ),
        followers: deserializeParam(
          data['Followers'],
          ParamType.int,
          false,
        ),
        following: deserializeParam(
          data['Following'],
          ParamType.int,
          false,
        ),
        posts: deserializeParam(
          data['Posts'],
          ParamType.int,
          false,
        ),
        gender: deserializeParam<Gender>(
          data['Gender'],
          ParamType.Enum,
          false,
        ),
      );

  @override
  String toString() => 'ProfileStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ProfileStruct &&
        profilepicture == other.profilepicture &&
        username == other.username &&
        name == other.name &&
        bio == other.bio &&
        link == other.link &&
        followers == other.followers &&
        following == other.following &&
        posts == other.posts &&
        gender == other.gender;
  }

  @override
  int get hashCode => const ListEquality().hash([
        profilepicture,
        username,
        name,
        bio,
        link,
        followers,
        following,
        posts,
        gender
      ]);
}

ProfileStruct createProfileStruct({
  String? profilepicture,
  String? username,
  String? name,
  String? bio,
  String? link,
  int? followers,
  int? following,
  int? posts,
  Gender? gender,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ProfileStruct(
      profilepicture: profilepicture,
      username: username,
      name: name,
      bio: bio,
      link: link,
      followers: followers,
      following: following,
      posts: posts,
      gender: gender,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ProfileStruct? updateProfileStruct(
  ProfileStruct? profile, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    profile
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addProfileStructData(
  Map<String, dynamic> firestoreData,
  ProfileStruct? profile,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (profile == null) {
    return;
  }
  if (profile.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && profile.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final profileData = getProfileFirestoreData(profile, forFieldValue);
  final nestedData = profileData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = profile.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getProfileFirestoreData(
  ProfileStruct? profile, [
  bool forFieldValue = false,
]) {
  if (profile == null) {
    return {};
  }
  final firestoreData = mapToFirestore(profile.toMap());

  // Add any Firestore field values
  profile.firestoreUtilData.fieldValues.forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getProfileListFirestoreData(
  List<ProfileStruct>? profiles,
) =>
    profiles?.map((e) => getProfileFirestoreData(e, true)).toList() ?? [];
