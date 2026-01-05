import 'package:mavbase/domain/entities/home_entity.dart';

/// Home model - DTO for API response
/// Maps to HomeEntity in domain layer
class HomeModel {
  final String title;
  final String description;
  final List<HomeItemModel> items;

  const HomeModel({
    required this.title,
    required this.description,
    required this.items,
  });

  /// Parse from JSON
  factory HomeModel.fromJson(Map<String, dynamic> json) {
    return HomeModel(
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => HomeItemModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'items': items.map((e) => e.toJson()).toList(),
    };
  }

  /// Convert to Entity
  HomeEntity toEntity() {
    return HomeEntity(
      title: title,
      description: description,
      items: items.map((e) => e.toEntity()).toList(),
    );
  }
}

/// Home item model
class HomeItemModel {
  final String id;
  final String name;
  final String icon;

  const HomeItemModel({
    required this.id,
    required this.name,
    required this.icon,
  });

  factory HomeItemModel.fromJson(Map<String, dynamic> json) {
    return HomeItemModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      icon: json['icon'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
    };
  }

  HomeItemEntity toEntity() {
    return HomeItemEntity(
      id: id,
      name: name,
      icon: icon,
    );
  }
}
