// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'incomes_category_dao.dart';

// ignore_for_file: type=lint
mixin _$IncomesCategoryDaoMixin on DatabaseAccessor<AppDatabase> {
  $IncomesCategoriesTableTable get incomesCategoriesTable =>
      attachedDatabase.incomesCategoriesTable;
  IncomesCategoryDaoManager get managers => IncomesCategoryDaoManager(this);
}

class IncomesCategoryDaoManager {
  final _$IncomesCategoryDaoMixin _db;
  IncomesCategoryDaoManager(this._db);
  $$IncomesCategoriesTableTableTableManager get incomesCategoriesTable =>
      $$IncomesCategoriesTableTableTableManager(
        _db.attachedDatabase,
        _db.incomesCategoriesTable,
      );
}
