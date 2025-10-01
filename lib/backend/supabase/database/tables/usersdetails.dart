import '../database.dart';

class UsersdetailsTable extends SupabaseTable<UsersdetailsRow> {
  @override
  String get tableName => 'Usersdetails';

  @override
  UsersdetailsRow createRow(Map<String, dynamic> data) => UsersdetailsRow(data);
}

class UsersdetailsRow extends SupabaseDataRow {
  UsersdetailsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => UsersdetailsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get name => getField<String>('Name');
  set name(String? value) => setField<String>('Name', value);

  String? get createdBy => getField<String>('created_by');
  set createdBy(String? value) => setField<String>('created_by', value);
}
