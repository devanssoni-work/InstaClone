// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class StorybackendStruct extends FFFirebaseStruct {
  StorybackendStruct({
    String? dp,
    String? username,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _dp = dp,
        _username = username,
        super(firestoreUtilData);

  // "dp" field.
  String? _dp;
  String get dp => _dp ?? '';
  set dp(String? val) => _dp = val;

  bool hasDp() => _dp != null;

  // "username" field.
  String? _username;
  String get username => _username ?? '';
  set username(String? val) => _username = val;

  bool hasUsername() => _username != null;

  static StorybackendStruct fromMap(Map<String, dynamic> data) =>
      StorybackendStruct(
        dp: data['dp'] as String?,
        username: data['username'] as String?,
      );

  static StorybackendStruct? maybeFromMap(dynamic data) => data is Map
      ? StorybackendStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'dp': _dp,
        'username': _username,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'dp': serializeParam(
          _dp,
          ParamType.String,
        ),
        'username': serializeParam(
          _username,
          ParamType.String,
        ),
      }.withoutNulls;

  static StorybackendStruct fromSerializableMap(Map<String, dynamic> data) =>
      StorybackendStruct(
        dp: deserializeParam(
          data['dp'],
          ParamType.String,
          false,
        ),
        username: deserializeParam(
          data['username'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'StorybackendStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is StorybackendStruct &&
        dp == other.dp &&
        username == other.username;
  }

  @override
  int get hashCode => const ListEquality().hash([dp, username]);
}

StorybackendStruct createStorybackendStruct({
  String? dp,
  String? username,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    StorybackendStruct(
      dp: dp,
      username: username,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

StorybackendStruct? updateStorybackendStruct(
  StorybackendStruct? storybackend, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    storybackend
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addStorybackendStructData(
  Map<String, dynamic> firestoreData,
  StorybackendStruct? storybackend,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (storybackend == null) {
    return;
  }
  if (storybackend.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && storybackend.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final storybackendData =
      getStorybackendFirestoreData(storybackend, forFieldValue);
  final nestedData =
      storybackendData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = storybackend.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getStorybackendFirestoreData(
  StorybackendStruct? storybackend, [
  bool forFieldValue = false,
]) {
  if (storybackend == null) {
    return {};
  }
  final firestoreData = mapToFirestore(storybackend.toMap());

  // Add any Firestore field values
  storybackend.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getStorybackendListFirestoreData(
  List<StorybackendStruct>? storybackends,
) =>
    storybackends?.map((e) => getStorybackendFirestoreData(e, true)).toList() ??
    [];
