import 'package:floor/floor.dart';
import '../models/scanned_tag.dart';

@dao
abstract class ScannedTagDao {
  @Query('SELECT * FROM scanned_tags ORDER BY scanned_at DESC')
  Future<List<ScannedTag>> findAllTags();

  @Query('SELECT * FROM scanned_tags WHERE epc LIKE :query OR tid LIKE :query ORDER BY scanned_at DESC')
  Future<List<ScannedTag>> searchTags(String query);

  @Query('SELECT * FROM scanned_tags WHERE scanned_at BETWEEN :startDate AND :endDate ORDER BY scanned_at DESC')
  Future<List<ScannedTag>> findTagsByDateRange(DateTime startDate, DateTime endDate);

  @insert
  Future<int> insertTag(ScannedTag tag);

  @insert
  Future<List<int>> insertTags(List<ScannedTag> tags);

  @update
  Future<int> updateTag(ScannedTag tag);

  @delete
  Future<int> deleteTag(ScannedTag tag);

  @Query('DELETE FROM scanned_tags')
  Future<void> deleteAllTags();

  @Query('SELECT COUNT(*) FROM scanned_tags')
  Future<int> getTagCount();
}
