import '../database.dart';

class PostsWithCommentCountTable
    extends SupabaseTable<PostsWithCommentCountRow> {
  @override
  String get tableName => 'posts_with_comment_count';

  @override
  PostsWithCommentCountRow createRow(Map<String, dynamic> data) =>
      PostsWithCommentCountRow(data);
}

class PostsWithCommentCountRow extends SupabaseDataRow {
  PostsWithCommentCountRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PostsWithCommentCountTable();

  int? get postId => getField<int>('post_id');
  set postId(int? value) => setField<int>('post_id', value);

  String? get title => getField<String>('title');
  set title(String? value) => setField<String>('title', value);

  String? get content => getField<String>('content');
  set content(String? value) => setField<String>('content', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get imageUrl => getField<String>('image_url');
  set imageUrl(String? value) => setField<String>('image_url', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  int? get commentCount => getField<int>('comment_count');
  set commentCount(int? value) => setField<int>('comment_count', value);
}
