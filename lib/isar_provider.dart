import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';

// main()でoverrideWithValueにより初期化済みインスタンスが注入される
final isarProvider = Provider<Isar>((ref) => throw UnimplementedError());
