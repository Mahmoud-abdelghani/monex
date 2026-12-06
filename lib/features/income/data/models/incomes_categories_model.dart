import 'package:monex/features/income/domain/entities/incomes_categories_entity.dart';

class IncomesCategoriesModel {
  final String id;
  final String name;
  final String icon;
  IncomesCategoriesModel({
    required this.id,
    required this.name,
    required this.icon,
  });

  factory IncomesCategoriesModel.fromJson(Map<String, dynamic> json) {
    return IncomesCategoriesModel(
      id: json['id'],
      name: json['title'],
      icon: json['icon'],
    );
  }

  IncomesCategoriesEntity toEntity() {
    return IncomesCategoriesEntity(id: id, name: name, icon: icon);
  }
}
