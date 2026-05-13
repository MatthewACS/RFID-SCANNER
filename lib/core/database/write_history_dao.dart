import 'package:floor/floor.dart';
import '../models/write_history.dart';

@dao
abstract class WriteHistoryDao {
  @Query('SELECT * FROM write_history ORDER BY written_at DESC')
  Future<List<WriteHistory>> findAllWriteHistory();

  @Query('SELECT * FROM write_history WHERE epc LIKE :query ORDER BY written_at DESC')
  Future<List<WriteHistory>> searchWriteHistory(String query);

  @insert
  Future<int> insertWriteHistory(WriteHistory writeHistory);

  @insert
  Future<List<int>> insertWriteHistories(List<WriteHistory> writeHistories);

  @delete
  Future<int> deleteWriteHistory(WriteHistory writeHistory);

  @Query('DELETE FROM write_history')
  Future<void> deleteAllWriteHistory();

  @Query('SELECT COUNT(*) FROM write_history')
  Future<int> getWriteHistoryCount();
}
