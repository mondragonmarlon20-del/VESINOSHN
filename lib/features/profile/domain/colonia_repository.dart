import 'package:vecino_hn/features/profile/domain/colonia_option.dart';

abstract class ColoniaRepository {
  Future<List<ColoniaOption>> fetchColonias();

  Future<ColoniaOption?> fetchById(String coloniaId);
}
