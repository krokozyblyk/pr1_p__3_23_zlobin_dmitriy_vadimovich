import 'package:meta/meta.dart';

@immutable
class CounterState {
  final bool isDarkTheme;
  final String name;
  final List<String> savedNames;
  final bool showTips;

  const CounterState({
    required this.isDarkTheme,
    required this.name,
    required this.savedNames,
    required this.showTips,
  });

  CounterState copyWith({
    bool? isDarkTheme,
    String? name,
    List<String>? savedNames,
    bool? showTips,
  }) {
    return CounterState(
      isDarkTheme: isDarkTheme ?? this.isDarkTheme,
      name: name ?? this.name,
      savedNames: savedNames ?? this.savedNames,
      showTips: showTips ?? this.showTips,
    );
  }
}