import 'package:flutter/material.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import 'backend/supabase/supabase.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:csv/csv.dart';
import 'package:synchronized/synchronized.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    secureStorage = FlutterSecureStorage();
    await _safeInitAsync(() async {
      _posts = (await secureStorage.getStringList('ff_posts'))
              ?.map((x) {
                try {
                  return PostStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _posts;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late FlutterSecureStorage secureStorage;

  List<StorybackendStruct> _storys = [
    StorybackendStruct.fromSerializableMap(jsonDecode(
        '{\"dp\":\"https://picsum.photos/seed/712/600\",\"username\":\"Sayan Somya\"}')),
    StorybackendStruct.fromSerializableMap(jsonDecode(
        '{\"dp\":\"https://picsum.photos/seed/421/600\",\"username\":\"Mayank\"}')),
    StorybackendStruct.fromSerializableMap(jsonDecode(
        '{\"dp\":\"https://picsum.photos/seed/494/600\",\"username\":\"Shailesh\"}')),
    StorybackendStruct.fromSerializableMap(jsonDecode(
        '{\"dp\":\"https://picsum.photos/seed/922/600\",\"username\":\"Devans\"}')),
    StorybackendStruct.fromSerializableMap(jsonDecode(
        '{\"dp\":\"https://picsum.photos/seed/462/600\",\"username\":\"user1\"}')),
    StorybackendStruct.fromSerializableMap(jsonDecode(
        '{\"dp\":\"https://picsum.photos/seed/589/600\",\"username\":\"user2\"}')),
    StorybackendStruct.fromSerializableMap(jsonDecode(
        '{\"dp\":\"https://picsum.photos/seed/726/600\",\"username\":\"user3\"}')),
    StorybackendStruct.fromSerializableMap(jsonDecode(
        '{\"dp\":\"https://picsum.photos/seed/683/600\",\"username\":\"user4\"}')),
    StorybackendStruct.fromSerializableMap(jsonDecode(
        '{\"dp\":\"https://picsum.photos/seed/550/600\",\"username\":\"user5\"}')),
    StorybackendStruct.fromSerializableMap(jsonDecode(
        '{\"dp\":\"https://picsum.photos/seed/0/600\",\"username\":\"user6\"}'))
  ];
  List<StorybackendStruct> get storys => _storys;
  set storys(List<StorybackendStruct> value) {
    _storys = value;
  }

  void addToStorys(StorybackendStruct value) {
    storys.add(value);
  }

  void removeFromStorys(StorybackendStruct value) {
    storys.remove(value);
  }

  void removeAtIndexFromStorys(int index) {
    storys.removeAt(index);
  }

  void updateStorysAtIndex(
    int index,
    StorybackendStruct Function(StorybackendStruct) updateFn,
  ) {
    storys[index] = updateFn(_storys[index]);
  }

  void insertAtIndexInStorys(int index, StorybackendStruct value) {
    storys.insert(index, value);
  }

  List<PostStruct> _posts = [
    PostStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d\",\"username\":\"user1\",\"likes\":\"430\",\"shares\":\"15\",\"comments\":\"200\",\"postdescription\":\"Lost in the silence of the mountains 🌄, where every step feels like freedom. Nature has its own way of healing the soul 🍃.\"}')),
    PostStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://images.unsplash.com/photo-1521747116042-5a810fda9664\",\"username\":\"user2\",\"likes\":\"2000\",\"shares\":\"2\",\"comments\":\"300\",\"postdescription\":\"Golden sunsets at the Golden Gate 🌅✨. Some views never get old, no matter how many times you see them 🌊.\"}')),
    PostStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://images.unsplash.com/photo-1494790108377-be9c29b29330\",\"username\":\"user3\",\"likes\":\"350\",\"shares\":\"50\",\"comments\":\"54\",\"postdescription\":\"Happiness is the best outfit ❤️✨. Smiles that shine brighter than the city lights 🌆\"}')),
    PostStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://images.unsplash.com/photo-1488426862026-3ee34a7d66df\",\"username\":\"user4\",\"likes\":\"321\",\"shares\":\"59\",\"comments\":\"154\",\"postdescription\":\"Serving vibes, not just posts 😎📸 … because every scroll deserves a little sparkle ✨🚀\"}'))
  ];
  List<PostStruct> get posts => _posts;
  set posts(List<PostStruct> value) {
    _posts = value;
    secureStorage.setStringList(
        'ff_posts', value.map((x) => x.serialize()).toList());
  }

  void deletePosts() {
    secureStorage.delete(key: 'ff_posts');
  }

  void addToPosts(PostStruct value) {
    posts.add(value);
    secureStorage.setStringList(
        'ff_posts', _posts.map((x) => x.serialize()).toList());
  }

  void removeFromPosts(PostStruct value) {
    posts.remove(value);
    secureStorage.setStringList(
        'ff_posts', _posts.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromPosts(int index) {
    posts.removeAt(index);
    secureStorage.setStringList(
        'ff_posts', _posts.map((x) => x.serialize()).toList());
  }

  void updatePostsAtIndex(
    int index,
    PostStruct Function(PostStruct) updateFn,
  ) {
    posts[index] = updateFn(_posts[index]);
    secureStorage.setStringList(
        'ff_posts', _posts.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInPosts(int index, PostStruct value) {
    posts.insert(index, value);
    secureStorage.setStringList(
        'ff_posts', _posts.map((x) => x.serialize()).toList());
  }

  List<String> _profileposts = [
    'https://picsum.photos/seed/784/600',
    'https://picsum.photos/seed/95/600',
    'https://picsum.photos/seed/198/600',
    'https://picsum.photos/seed/191/600',
    'https://picsum.photos/seed/38/600',
    'https://picsum.photos/seed/148/600',
    'https://picsum.photos/seed/685/600',
    'https://picsum.photos/seed/11/600',
    'https://picsum.photos/seed/895/600',
    'https://picsum.photos/seed/167/600',
    'https://picsum.photos/seed/513/600',
    'https://picsum.photos/seed/701/600',
    'https://picsum.photos/seed/337/600',
    'https://picsum.photos/seed/346/600',
    'https://picsum.photos/seed/586/600'
  ];
  List<String> get profileposts => _profileposts;
  set profileposts(List<String> value) {
    _profileposts = value;
  }

  void addToProfileposts(String value) {
    profileposts.add(value);
  }

  void removeFromProfileposts(String value) {
    profileposts.remove(value);
  }

  void removeAtIndexFromProfileposts(int index) {
    profileposts.removeAt(index);
  }

  void updateProfilepostsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    profileposts[index] = updateFn(_profileposts[index]);
  }

  void insertAtIndexInProfileposts(int index, String value) {
    profileposts.insert(index, value);
  }

  ProfileStruct _Profiledeatils = ProfileStruct.fromSerializableMap(jsonDecode(
      '{\"Profilepicture\":\"https://picsum.photos/200/200\",\"username\":\"_devanssoni\",\"Name\":\"Devans Soni\",\"Bio\":\"IIESTS 2025\\nEx Navodayan\",\"Followers\":\"980\",\"Following\":\"1090\",\"Posts\":\"14\",\"Gender\":\"Male\"}'));
  ProfileStruct get Profiledeatils => _Profiledeatils;
  set Profiledeatils(ProfileStruct value) {
    _Profiledeatils = value;
  }

  void updateProfiledeatilsStruct(Function(ProfileStruct) updateFn) {
    updateFn(_Profiledeatils);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}

extension FlutterSecureStorageExtensions on FlutterSecureStorage {
  static final _lock = Lock();

  Future<void> writeSync({required String key, String? value}) async =>
      await _lock.synchronized(() async {
        await write(key: key, value: value);
      });

  void remove(String key) => delete(key: key);

  Future<String?> getString(String key) async => await read(key: key);
  Future<void> setString(String key, String value) async =>
      await writeSync(key: key, value: value);

  Future<bool?> getBool(String key) async => (await read(key: key)) == 'true';
  Future<void> setBool(String key, bool value) async =>
      await writeSync(key: key, value: value.toString());

  Future<int?> getInt(String key) async =>
      int.tryParse(await read(key: key) ?? '');
  Future<void> setInt(String key, int value) async =>
      await writeSync(key: key, value: value.toString());

  Future<double?> getDouble(String key) async =>
      double.tryParse(await read(key: key) ?? '');
  Future<void> setDouble(String key, double value) async =>
      await writeSync(key: key, value: value.toString());

  Future<List<String>?> getStringList(String key) async =>
      await read(key: key).then((result) {
        if (result == null || result.isEmpty) {
          return null;
        }
        return CsvToListConverter()
            .convert(result)
            .first
            .map((e) => e.toString())
            .toList();
      });
  Future<void> setStringList(String key, List<String> value) async =>
      await writeSync(key: key, value: ListToCsvConverter().convert([value]));
}
