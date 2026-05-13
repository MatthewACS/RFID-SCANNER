import '../core/database/app_database.dart';
import '../core/database/write_history_dao.dart';
import '../models/write_history.dart';

class WriteHistoryRepository {
  final WriteHistoryDao _writeHistoryDao;

  WriteHistoryRepository(this._writeHistoryDao);

  Future<List<WriteHistory>> getAllWriteHistory() {
    return _writeHistoryDao.findAllWriteHistory();
  }

  Future<List<WriteHistory>> searchWriteHistory(String query) {
    return _writeHistoryDao.searchWriteHistory('%$query%');
  }

  Future<int> addWriteHistory(WriteHistory writeHistory) {
    return _writeHistoryDao.insertWriteHistory(writeHistory);
  }

  Future<List<int>> addWriteHistories(List<WriteHistory> writeHistories) {
    return _writeHistoryDao.insertWriteHistories(writeHistories);
  }

  Future<int> deleteWriteHistory(WriteHistory writeHistory) {
    return _writeHistoryDao.deleteWriteHistory(writeHistory);
  }

  Future<void> deleteAllWriteHistory() {
    return _writeHistoryDao.deleteAllWriteHistory();
  }

  Future<int> getWriteHistoryCount() {
    return _writeHistoryDao.getWriteHistoryCount();
  }
}
