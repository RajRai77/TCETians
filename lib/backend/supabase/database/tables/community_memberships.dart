import '../database.dart';

class CommunityMembershipsTable extends SupabaseTable<CommunityMembershipsRow> {
  @override
  String get tableName => 'community_memberships';

  @override
  CommunityMembershipsRow createRow(Map<String, dynamic> data) =>
      CommunityMembershipsRow(data);
}

class CommunityMembershipsRow extends SupabaseDataRow {
  CommunityMembershipsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CommunityMembershipsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get communityId => getField<int>('community_id');
  set communityId(int? value) => setField<int>('community_id', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);
}
