import 'package:dartz/dartz.dart';
import 'package:mavbase/core/error/failure.dart';
import 'package:mavbase/core/network/api_service.dart';
import 'package:mavbase/data/models/home_model.dart';
import 'package:mavbase/domain/entities/home_entity.dart';
import 'package:mavbase/domain/repositories/home_repository.dart';

/// Implementation of HomeRepository
/// Uses ApiService for network calls with Either pattern
class HomeRepositoryImpl implements HomeRepository {
  // ignore: unused_field - Will be used when switching to real API
  final ApiService _apiService;

  HomeRepositoryImpl({required ApiService apiService}) : _apiService = apiService;

  @override
  Future<Either<Failure, HomeEntity>> getHomeData() async {
    // For demo, using mock data
    // In production, replace with actual API call:
    // return _apiService.get(
    //   ApiEndpoints.home,
    //   parser: (data) => HomeModel.fromJson(data).toEntity(),
    // );

    // Simulate API delay
    await Future.delayed(const Duration(seconds: 1));

    // Mock success response
    const model = HomeModel(
      title: 'Welcome to Mavbase',
      description: 'A Flutter project with Data-Domain-Presentation architecture',
      items: [
        HomeItemModel(id: '1', name: 'Dashboard', icon: 'dashboard'),
        HomeItemModel(id: '2', name: 'Profile', icon: 'person'),
        HomeItemModel(id: '3', name: 'Settings', icon: 'settings'),
        HomeItemModel(id: '4', name: 'Notifications', icon: 'notifications'),
      ],
    );

    return Right(model.toEntity());

    // Example of returning failure:
    // return const Left(ServerFailure(message: 'Failed to load data'));
  }
}
