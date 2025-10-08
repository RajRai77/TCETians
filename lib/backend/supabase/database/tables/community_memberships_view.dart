import '../database.dart';

class CommunityMembershipsViewTable
    extends SupabaseTable<CommunityMembershipsViewRow> {
  @override
  String get tableName => 'community_memberships_view';

  @override
  CommunityMembershipsViewRow createRow(Map<String, dynamic> data) =>
      CommunityMembershipsViewRow(data);
}

class CommunityMembershipsViewRow extends SupabaseDataRow {
  CommunityMembershipsViewRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CommunityMembershipsViewTable();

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

  int? get rank => getField<int>('rank');
  set rank(int? value) => setField<int>('rank', value);
}
