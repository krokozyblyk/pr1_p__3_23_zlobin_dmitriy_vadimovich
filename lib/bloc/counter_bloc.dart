import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'counter_event.dart';
import 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(const CounterState(isDarkTheme: false, name: '', savedNames: [], showTips: false)) {
    _loadSettings();
    on<ToggleThemeEvent>(_toggleTheme);
    on<UpdateNameEvent>(_updateName);
    on<SaveNameEvent>(_saveName);
    on<ToggleTipsEvent>(_toggleTips);
  }

  void _toggleTheme(ToggleThemeEvent event, Emitter<CounterState> emit) {
    emit(state.copyWith(isDarkTheme: !state.isDarkTheme));
    _saveSettings();
  }

  void _updateName(UpdateNameEvent event, Emitter<CounterState> emit) {
    emit(state.copyWith(name: event.name));
  }

  void _saveName(SaveNameEvent event, Emitter<CounterState> emit) {
    List<String> updatedNames = List.from(state.savedNames);
    if (state.name.isNotEmpty) {
      updatedNames.add(state.name);
    }
    
    emit(state.copyWith(
      savedNames: updatedNames,
      name: '', 
    ));
    _saveSettings();
  }

  void _toggleTips(ToggleTipsEvent event, Emitter<CounterState> emit) {
    emit(state.copyWith(showTips: !state.showTips));
    _saveSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final String? savedNamesJson = prefs.getString('savedNames');
    List<String> savedNames = [];

    if (savedNamesJson != null) {
      savedNames = List<String>.from(json.decode(savedNamesJson));
    }

    emit(state.copyWith(
      isDarkTheme: prefs.getBool('isDarkTheme') ?? false,
      savedNames: savedNames,
      showTips: prefs.getBool('showTips') ?? false,
    ));
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool('isDarkTheme', state.isDarkTheme);
    prefs.setString('savedNames', json.encode(state.savedNames));
    prefs.setBool('showTips', state.showTips);
  }
}