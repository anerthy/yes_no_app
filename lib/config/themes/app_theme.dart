import 'package:flutter/material.dart';

const Color _brandColor = Color.fromARGB(255, 0, 170, 19);
const Color _secondaryColor = Color.fromARGB(255, 102, 102, 102);

const List<Color> colorThemes = [_brandColor, _secondaryColor];

class AppTheme {

  final int selectedColor; 

  AppTheme({this.selectedColor = 0})
  :assert(selectedColor >= 0 && selectedColor < colorThemes.length, 'selectedColor must be between 0 and ${colorThemes.length - 1}');

  ThemeData theme(){
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: colorThemes[selectedColor]),
      appBarTheme: const AppBarTheme(
        backgroundColor: _brandColor,
        foregroundColor: Colors.white,
      ),
      // brightness: Brightness.dark,
    );
  }

}