import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/features/profile/data/colonia_repository.dart';
import 'package:vecino_hn/features/profile/domain/colonia_option.dart';

final coloniasProvider = FutureProvider<List<ColoniaOption>>((ref) async {
  final repository = ref.watch(coloniaRepositoryProvider);
  return repository.fetchColonias();
});
