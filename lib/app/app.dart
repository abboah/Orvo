import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/config/brand.dart';
import 'router.dart';
import 'theme.dart';

class OrvoApp extends ConsumerWidget {
  const OrvoApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final brand = ref.watch(brandProvider);
    return MaterialApp.router(
      title: brand.name,
      theme: buildTheme(brand, Brightness.light),
      darkTheme: buildTheme(brand, Brightness.dark),
      routerConfig: ref.watch(routerProvider),
    );
  }
}
