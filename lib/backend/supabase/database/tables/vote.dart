import '../database.dart';

class VoteTable extends SupabaseTable<VoteRow> {
  @override
  String get tableName => 'vote';

  @override
  VoteRow createRow(Map<String, dynamic> data) => VoteRow(data);
}

class VoteRow extends SupabaseDataRow {
  VoteRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => VoteTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int? get postId => getField<int>('post_id');
  set postId(int? value) => setField<int>('post_id', value);

  int? get commentId => getField<int>('Comment_id');
  set commentId(int? value) => setField<int>('Comment_id', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  int? get voteType => getField<int>('vote_type');
  set voteType(int? value) => setField<int>('vote_type', value);
}
