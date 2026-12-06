import 'package:monex/features/expense/domain/entities/expense_category_entity.dart';

class ExpenseCategoryModel {
  final String id;
  final String name;
  final String icon;

  ExpenseCategoryModel({
    required this.id,
    required this.name,
    required this.icon,
  });

  factory ExpenseCategoryModel.fromJson(Map<String, dynamic> json) {
    return ExpenseCategoryModel(
      id: json['id'] as String,
      name: json['title'] as String,
      icon: json['icon'] as String,
    );
  }

  ExpenseCategoryEntity toEntity() {
    return ExpenseCategoryEntity(
      id: id,
      name: name,
      icon: icon,
    );
  }


}
