import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'theme_event.dart';
part 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  static const String _themeKey = 'theme_mode';
  final SharedPreferences sharedPreferences;
  
  ThemeBloc({required this.sharedPreferences}) : super(const ThemeState()) {
    on<ThemeChanged>(_onThemeChanged);
    on<ThemeLoaded>(_onThemeLoaded);
    
    add(ThemeLoaded());
  }
  
  Future<void> _onThemeChanged(
    ThemeChanged event,
    Emitter<ThemeState> emit,
  ) async {
    emit(state.copyWith(isDarkMode: event.isDarkMode));
    await sharedPreferences.setBool(_themeKey, event.isDarkMode);
  }
  
  Future<void> _onThemeLoaded(
    ThemeLoaded event,
    Emitter<ThemeState> emit,
  ) async {
    final isDarkMode = sharedPreferences.getBool(_themeKey) ?? true;
    emit(state.copyWith(isDarkMode: isDarkMode));
  }
}
