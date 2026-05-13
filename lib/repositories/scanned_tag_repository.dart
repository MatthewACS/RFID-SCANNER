import '../core/database/app_database.dart';
import '../core/database/scanned_tag_dao.dart';
import '../models/scanned_tag.dart';

class ScannedTagRepository {
  final ScannedTagDao _scannedTagDao;

  ScannedTagRepository(this._scannedTagDao);

  Future<List<ScannedTag>> getAllTags() {
    return _scannedTagDao.findAllTags();
  }

  Future<List<ScannedTag>> searchTags(String query) {
    return _scannedTagDao.searchTags('%$query%');
  }

  Future<List<ScannedTag>> getTagsByDateRange(DateTime startDate, DateTime endDate) {
    return _scannedTagDao.findTagsByDateRange(startDate, endDate);
  }

  Future<int> addTag(ScannedTag tag) {
    return _scannedTagDao.insertTag(tag);
  }

  Future<List<int>> addTags(List<ScannedTag> tags) {
    return _scannedTagDao.insertTags(tags);
  }

  Future<int> updateTag(ScannedTag tag) {
    return _scannedTagDao.updateTag(tag);
  }

  Future<int> deleteTag(ScannedTag tag) {
    return _scannedTagDao.deleteTag(tag);
  }

  Future<void> deleteAllTags() {
    return _scannedTagDao.deleteAllTags();
  }

  Future<int> getTagCount() {
    return _scannedTagDao.getTagCount();
  }
}
