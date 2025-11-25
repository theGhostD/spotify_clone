import 'package:flutter/material.dart';
import 'package:spotify_clone/config/themes/themes.dart' show AppColors;

class SearchInput extends StatelessWidget {
  const SearchInput({super.key, required this.controller});

  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onSubmitted: (value) {
        print(value);
      },
      decoration: InputDecoration(
        border: InputBorder.none,
        filled: true,
        prefixIcon: Icon(Icons.search, color: AppColors.borderPrimary,),
        
        
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 0),
        
       
      
      ),
    );
  }
}
