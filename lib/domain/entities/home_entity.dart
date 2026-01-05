import 'package:equatable/equatable.dart';

/// Home entity - business model
class HomeEntity extends Equatable {
  final String title;
  final String description;
  final List<HomeItemEntity> items;

  const HomeEntity({
    required this.title,
    required this.description,
    required this.items,
  });

  @override
  List<Object?> get props => [title, description, items];
}

/// Home item entity
class HomeItemEntity extends Equatable {
  final String id;
  final String name;
  final String icon;

  const HomeItemEntity({
    required this.id,
    required this.name,
    required this.icon,
  });

  @override
  List<Object?> get props => [id, name, icon];
}
