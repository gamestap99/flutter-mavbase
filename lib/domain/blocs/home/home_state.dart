part of 'home_bloc.dart';

/// Home state status
enum HomeStatus { initial, loading, success, failure }

/// Home state
final class HomeState extends Equatable {
  final HomeStatus status;
  final HomeEntity? data;
  final String? errorMessage;
  
  // Counter state - example of local UI state managed by BLoC
  final int counter;

  const HomeState({
    this.status = HomeStatus.initial,
    this.data,
    this.errorMessage,
    this.counter = 0,
  });

  /// Copy with new values
  HomeState copyWith({
    HomeStatus? status,
    HomeEntity? data,
    String? errorMessage,
    int? counter,
  }) {
    return HomeState(
      status: status ?? this.status,
      data: data ?? this.data,
      errorMessage: errorMessage ?? this.errorMessage,
      counter: counter ?? this.counter,
    );
  }

  @override
  List<Object?> get props => [status, data, errorMessage, counter];
}
