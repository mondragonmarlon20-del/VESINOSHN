import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/core/widgets/app_state_view.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/profile/application/colonias_provider.dart';

class ColoniaSetupPage extends ConsumerWidget {
  const ColoniaSetupPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final coloniasAsync = ref.watch(coloniasProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Tu colonia')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Selecciona tu colonia para filtrar el contenido local y bloquear lo que no te corresponde ver.',
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 24),
          ...coloniasAsync.when(
            data: (colonias) {
              if (colonias.isEmpty) {
                return [
                  const Card(
                    child: AppStateView.empty(
                      title: 'Sin colonias disponibles',
                      message:
                          'Aun no hay colonias activas para seleccionar en esta ciudad piloto.',
                    ),
                  ),
                ];
              }

              return colonias
                  .map(
                    (colonia) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Card(
                        child: ListTile(
                          title: Text(colonia.nombre),
                          subtitle: Text('${colonia.ciudad}, ${colonia.depto}'),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () async {
                            await ref
                                .read(sessionControllerProvider.notifier)
                                .selectColonia(
                                  coloniaId: colonia.id,
                                  coloniaNombre: colonia.nombre,
                                  ciudad: colonia.ciudad,
                                  depto: colonia.depto,
                                );
                          },
                        ),
                      ),
                    ),
                  )
                  .toList();
            },
            loading: () => [
              const Card(
                child: AppStateView.loading(
                  message: 'Cargando colonias disponibles...',
                ),
              ),
            ],
            error: (error, stackTrace) => [
              Card(
                child: AppStateView.error(
                  title: 'No se pudieron cargar las colonias',
                  message: error.toString(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
