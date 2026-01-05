part of 'home_bloc.dart';

/// Home events
sealed class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

/// Load home data event
final class HomeLoadRequested extends HomeEvent {
  const HomeLoadRequested();
}

/// Refresh home data event
final class HomeRefreshRequested extends HomeEvent {
  const HomeRefreshRequested();
}

// ============================================================
// Counter Events - Example of local UI state in BLoC
// ============================================================

/// Increment counter
final class HomeCounterIncremented extends HomeEvent {
  const HomeCounterIncremented();
}

/// Decrement counter
final class HomeCounterDecremented extends HomeEvent {
  const HomeCounterDecremented();
}

/// Reset counter
final class HomeCounterReset extends HomeEvent {
  const HomeCounterReset();
}
