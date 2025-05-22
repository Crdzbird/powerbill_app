import 'package:floor/floor.dart';
import 'package:local_powerbill/src/entities/power_bill/powerbill_entity.dart';

@dao
abstract class PowerbillDao {
  @Insert(onConflict: OnConflictStrategy.replace)
  Future<void> insertPowerbill(PowerbillEntity powerbill);
  @Insert(onConflict: OnConflictStrategy.replace)
  Future<List<int>> insertPowerbills(List<PowerbillEntity> powerbills);
  @update
  Future<void> updatePowerbill(PowerbillEntity powerbill);
  @delete
  Future<void> deletePowerbill(PowerbillEntity powerbill);
  @Query('SELECT * FROM PowerbillEntity WHERE id = :id')
  Future<PowerbillEntity?> getPowerbillById(int id);
  @Query('SELECT * FROM PowerbillEntity WHERE date = :date')
  Future<List<PowerbillEntity>> getPowerbillByDate(DateTime date);
  @Query(
    'SELECT * FROM PowerbillEntity where cheapest = true order by date desc limit 1',
  )
  Future<PowerbillEntity?> getCheapestPowerbillToday();
  @Query('SELECT * FROM PowerbillEntity')
  Future<List<PowerbillEntity>> getAllPowerbills();
  @Query(
    'SELECT * FROM PowerbillEntity WHERE date >= :startDate AND date <= :endDate',
  )
  Future<List<PowerbillEntity>> getPowerbillsByDateRange(
    DateTime startDate,
    DateTime endDate,
  );
  @Query('SELECT * FROM PowerbillEntity where cheapest = true')
  Future<List<PowerbillEntity>> getAllCheapestPowerbills();
  @Query('DELETE FROM PowerbillEntity')
  Future<void> deleteAllPowerbills();
  @Query('DELETE FROM PowerbillEntity WHERE date = :date')
  Future<void> deletePowerbillByDate(DateTime date);
  @Query('SELECT * FROM PowerbillEntity WHERE date = :date limit 1')
  Future<PowerbillEntity?> recordsExist(DateTime date);
  @Query('SELECT DISTINCT date from PowerbillEntity ORDER BY date ASC')
  Future<List<DateTime>> getUniqueDates();
}
