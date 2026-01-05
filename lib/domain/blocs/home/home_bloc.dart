import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mavbase/core/utils/logger.dart';
import 'package:mavbase/domain/entities/home_entity.dart';
import 'package:mavbase/domain/repositories/home_repository.dart';

part 'home_event.dart';
part 'home_state.dart';

/// Home BLoC - handles business logic for Home feature
/// 
/// Demonstrates:
/// - API data loading with Either pattern
/// - Local UI state (counter) managed through BLoC instead of setState
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository _repository;

  HomeBloc({required HomeRepository repository})
      : _repository = repository,
        super(const HomeState()) {
    // Data events
    on<HomeLoadRequested>(_onLoadRequested);
    on<HomeRefreshRequested>(_onRefreshRequested);
    
    // Counter events - local UI state
    on<HomeCounterIncremented>(_onCounterIncremented);
    on<HomeCounterDecremented>(_onCounterDecremented);
    on<HomeCounterReset>(_onCounterReset);
  }

  // ============================================================
  // Data Loading Handlers
  // ============================================================

  Future<void> _onLoadRequested(
    HomeLoadRequested event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(status: HomeStatus.loading));

    final result = await _repository.getHomeData();

    result.fold(
      (failure) {
        AppLogger.error('Failed to load home data: ${failure.message}');
        emit(state.copyWith(
          status: HomeStatus.failure,
          errorMessage: failure.message,
        ));
      },
      (data) {
        emit(state.copyWith(
          status: HomeStatus.success,
          data: data,
        ));
      },
    );
  }

  Future<void> _onRefreshRequested(
    HomeRefreshRequested event,
    Emitter<HomeState> emit,
  ) async {
    final result = await _repository.getHomeData();

    result.fold(
      (failure) {
        AppLogger.error('Failed to refresh home data: ${failure.message}');
        emit(state.copyWith(
          status: HomeStatus.failure,
          errorMessage: failure.message,
        ));
      },
      (data) {
        emit(state.copyWith(
          status: HomeStatus.success,
          data: data,
        ));
      },
    );
  }

  // ============================================================
  // Counter Handlers - Example of replacing setState with BLoC
  // ============================================================

  /// Increment counter
  /// Instead of: setState(() => _counter++)
  void _onCounterIncremented(
    HomeCounterIncremented event,
    Emitter<HomeState> emit,
  ) {
    emit(state.copyWith(counter: state.counter + 1));
  }

  /// Decrement counter
  /// Instead of: setState(() => _counter--)
  void _onCounterDecremented(
    HomeCounterDecremented event,
    Emitter<HomeState> emit,
  ) {
    emit(state.copyWith(counter: state.counter - 1));
  }

  /// Reset counter
  /// Instead of: setState(() => _counter = 0)
  void _onCounterReset(
    HomeCounterReset event,
    Emitter<HomeState> emit,
  ) {
    emit(state.copyWith(counter: 0));
  }
}
