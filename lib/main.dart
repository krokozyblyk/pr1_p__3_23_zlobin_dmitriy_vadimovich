import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pr1_p_3_23_zlobin_dmitriy_vadimovich/bloc/counter_event.dart' show SaveNameEvent, ToggleThemeEvent, ToggleTipsEvent, UpdateNameEvent;
import 'bloc/counter_bloc.dart';
import 'bloc/counter_state.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterBloc(),
      child: BlocBuilder<CounterBloc, CounterState>(
        builder: (context, state) {
          return MaterialApp(
            theme: state.isDarkTheme ? ThemeData.dark() : ThemeData.light(),
            home: SettingsScreen(),
          );
        },
      ),
    );
  }
}

class SettingsScreen extends StatefulWidget {
  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final TextEditingController _nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadInitialName();
  }

  void _loadInitialName() {
    final state = BlocProvider.of<CounterBloc>(context).state;
    _nameController.text = state.name;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bloc = BlocProvider.of<CounterBloc>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Настройки приложения'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: BlocBuilder<CounterBloc, CounterState>(
          builder: (context, state) {
            if (_nameController.text != state.name) {
              _nameController.text = state.name;
              _nameController.selection = TextSelection.fromPosition(
                TextPosition(offset: state.name.length),
              );
            }
            
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Переключатель темы
                SwitchListTile(
                  title: Text('Тёмная тема'),
                  value: state.isDarkTheme,
                  onChanged: (value) => bloc.add(ToggleThemeEvent()),
                ),
                SizedBox(height: 20),
                // Поле для ввода имени
                TextField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: 'Введите ваше имя',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 12),
                  ),
                  onChanged: (value) => bloc.add(UpdateNameEvent(value)),
                  textDirection: TextDirection.ltr,
                ),
                SizedBox(height: 20),
                // Toggle подсказок
                SwitchListTile(
                  title: Text('Включить подсказки'),
                  value: state.showTips,
                  onChanged: (value) => bloc.add(ToggleTipsEvent()),
                ),
                SizedBox(height: 20),
                // Кнопка сохранения имени
                ElevatedButton(
                  onPressed: () {
                    bloc.add(SaveNameEvent());
                    FocusScope.of(context).unfocus(); 
                  },
                  child: Text('Сохранить имя'),
                ),
                SizedBox(height: 20),
                // Список сохранённых имён
                Text(
                  'Сохранённые имена:',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Expanded(
                  child: ListView.builder(
                    itemCount: state.savedNames.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(
                          state.savedNames[index],
                          textDirection: TextDirection.ltr,
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}