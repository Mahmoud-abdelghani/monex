// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expenses_category_dao.dart';

// ignore_for_file: type=lint
mixin _$ExpensesCategoryDaoMixin on DatabaseAccessor<AppDatabase> {
  $CategoriesTableTable get categoriesTable => attachedDatabase.categoriesTable;
  ExpensesCategoryDaoManager get managers => ExpensesCategoryDaoManager(this);
}

class ExpensesCategoryDaoManager {
  final _$ExpensesCategoryDaoMixin _db;
  ExpensesCategoryDaoManager(this._db);
  $$CategoriesTableTableTableManager get categoriesTable =>
      $$CategoriesTableTableTableManager(
        _db.attachedDatabase,
        _db.categoriesTable,
      );
}
