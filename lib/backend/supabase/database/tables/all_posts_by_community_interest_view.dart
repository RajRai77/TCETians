import '../database.dart';

class AllPostsByCommunityInterestViewTable
    extends SupabaseTable<AllPostsByCommunityInterestViewRow> {
  @override
  String get tableName => 'all_posts_by_community_interest_view';

  @override
  AllPostsByCommunityInterestViewRow createRow(Map<String, dynamic> data) =>
      AllPostsByCommunityInterestViewRow(data);
}

class AllPostsByCommunityInterestViewRow extends SupabaseDataRow {
  AllPostsByCommunityInterestViewRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AllPostsByCommunityInterestViewTable();

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  int? get communityId => getField<int>('community_id');
  set communityId(int? value) => setField<int>('community_id', value);

  String? get communityName => getField<String>('community_name');
  set communityName(String? value) => setField<String>('community_name', value);

  String? get communityDescription => getField<String>('community_description');
  set communityDescription(String? value) =>
      setField<String>('community_description', value);

  String? get communityBannerUrl => getField<String>('community_banner_url');
  set communityBannerUrl(String? value) =>
      setField<String>('community_banner_url', value);

  int? get postId => getField<int>('post_id');
  set postId(int? value) => setField<int>('post_id', value);

  String? get postTitle => getField<String>('post_title');
  set postTitle(String? value) => setField<String>('post_title', value);

  String? get postContent => getField<String>('post_content');
  set postContent(String? value) => setField<String>('post_content', value);

  String? get postImageUrl => getField<String>('post_image_url');
  set postImageUrl(String? value) => setField<String>('post_image_url', value);

  DateTime? get postCreatedAt => getField<DateTime>('post_created_at');
  set postCreatedAt(DateTime? value) =>
      setField<DateTime>('post_created_at', value);

  int? get commentId => getField<int>('comment_id');
  set commentId(int? value) => setField<int>('comment_id', value);

  String? get commentContent => getField<String>('comment_content');
  set commentContent(String? value) =>
      setField<String>('comment_content', value);

  DateTime? get commentCreatedAt => getField<DateTime>('comment_created_at');
  set commentCreatedAt(DateTime? value) =>
      setField<DateTime>('comment_created_at', value);

  String? get commentUserId => getField<String>('comment_user_id');
  set commentUserId(String? value) =>
      setField<String>('comment_user_id', value);

  int? get totalVotes => getField<int>('total_votes');
  set totalVotes(int? value) => setField<int>('total_votes', value);

  int? get rank => getField<int>('rank');
  set rank(int? value) => setField<int>('rank', value);
}
