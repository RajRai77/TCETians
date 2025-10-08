import '../database.dart';

class ModerationTable extends SupabaseTable<ModerationRow> {
  @override
  String get tableName => 'moderation';

  @override
  ModerationRow createRow(Map<String, dynamic> data) => ModerationRow(data);
}

class ModerationRow extends SupabaseDataRow {
  ModerationRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ModerationTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get communityId => getField<int>('community_id');
  set communityId(int? value) => setField<int>('community_id', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get role => getField<String>('role');
  set role(String? value) => setField<String>('role', value);
}
