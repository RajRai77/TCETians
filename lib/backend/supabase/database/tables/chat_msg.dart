import '../database.dart';

class ChatMsgTable extends SupabaseTable<ChatMsgRow> {
  @override
  String get tableName => 'chat_msg';

  @override
  ChatMsgRow createRow(Map<String, dynamic> data) => ChatMsgRow(data);
}

class ChatMsgRow extends SupabaseDataRow {
  ChatMsgRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ChatMsgTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get message => getField<String>('message');
  set message(String? value) => setField<String>('message', value);

  int? get chatId => getField<int>('chat_id');
  set chatId(int? value) => setField<int>('chat_id', value);
}
