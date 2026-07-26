import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/gallery_model.dart';
import 'theme/app_theme.dart';
import 'widgets/main_navigation.dart';

void main() {
  runApp(const WeddingApp());
}

class WeddingApp extends StatelessWidget {
  const WeddingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GalleryModel(),
      child: MaterialApp(
        title: 'Mr Mark Mensah & Mrs Josephine Mensah — Our Wedding',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const MainNavigation(),
      ),
    );
  }
}
