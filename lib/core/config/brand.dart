import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Everything that changes between Orvo and a client build.
class Brand {
  const Brand({
    required this.name,
    required this.seedColor,
    required this.currencyCode,
  });

  final String name;
  final Color seedColor;
  final String currencyCode;
}

const orvoBrand = Brand(
  name: 'Orvo',
  seedColor: Color(0xFF0F6B5C),
  currencyCode: 'GHS',
);

final brandProvider = Provider<Brand>((ref) => orvoBrand);
