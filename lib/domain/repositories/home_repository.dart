import 'package:dartz/dartz.dart';
import 'package:mavbase/core/error/failure.dart';
import 'package:mavbase/domain/entities/home_entity.dart';

/// Abstract repository interface for Home
/// Defined in domain layer, implemented in data layer
abstract class HomeRepository {
  /// Fetch home data
  /// Returns `Either<Failure, HomeEntity>` for explicit error handling
  Future<Either<Failure, HomeEntity>> getHomeData();
}
