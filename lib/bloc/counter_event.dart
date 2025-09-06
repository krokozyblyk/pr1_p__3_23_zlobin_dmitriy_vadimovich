import 'package:meta/meta.dart';

@immutable
abstract class CounterEvent {}

class ToggleThemeEvent extends CounterEvent {}

class UpdateNameEvent extends CounterEvent {
  final String name;
  UpdateNameEvent(this.name);
}

class SaveNameEvent extends CounterEvent {}

class ToggleTipsEvent extends CounterEvent {}