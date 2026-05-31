import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/core/analytics/analytics_events.dart';
import 'package:vecino_hn/core/analytics/analytics_service.dart';
import 'package:vecino_hn/core/widgets/app_state_view.dart';
import 'package:vecino_hn/features/profile/application/current_user_profile_provider.dart';
import 'package:vecino_hn/features/profile/data/firestore_profile_repository.dart';
import 'package:vecino_hn/features/profile/domain/user_profile.dart';

class VerificationPage extends ConsumerStatefulWidget {
  const VerificationPage({super.key});

  @override
  ConsumerState<VerificationPage> createState() => _VerificationPageState();
}

class _VerificationPageState extends ConsumerState<VerificationPage> {
  bool _isSubmitting = false;
  bool _didTrackOpen = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_didTrackOpen) {
      return;
    }

    _didTrackOpen = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(analyticsServiceProvider).logEvent(AnalyticsEvents.verificationStarted);
    });
  }

  @override
  Widget build(BuildContext context) {
    final profileAsync = ref.watch(currentUserProfileProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Verificacion'),
      ),
      body: profileAsync.when(
        data: (profile) {
          if (profile == null) {
            return const AppStateView.empty(
              title: 'Perfil no disponible',
              message: 'No se pudo cargar la informacion de verificacion de tu cuenta.',
            );
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Estado actual', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 12),
                      Chip(
                        avatar: const Icon(Icons.verified_outlined, size: 18),
                        label: Text(profile.verificationBadgeLabel),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _descriptionForLevel(profile),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Niveles del MVP', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 12),
                      const _VerificationLevelRow(level: 'none', label: 'Sin verificacion'),
                      const _VerificationLevelRow(level: 'telefono', label: 'Verificado por telefono'),
                      const _VerificationLevelRow(level: 'recibo_pendiente', label: 'Recibo enviado para revision'),
                      const _VerificationLevelRow(level: 'recibo_aprobado', label: 'Recibo aprobado manualmente'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Solicitud basica', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 12),
                      Text(
                        profile.canRequestDocumentReview
                            ? 'Puedes dejar tu cuenta en revision basica para recibo. Esto marca el perfil como `recibo_pendiente` mientras un admin lo valida.'
                            : 'Tu estado actual ya no requiere una solicitud basica desde esta pantalla.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        onPressed: profile.canRequestDocumentReview && !_isSubmitting
                            ? () => _submitVerificationRequest(profile)
                            : null,
                        icon: _isSubmitting
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.upload_file_outlined),
                        label: Text(_isSubmitting ? 'Enviando...' : 'Solicitar revision basica'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
        loading: () => const AppStateView.loading(message: 'Cargando verificacion...'),
        error: (error, stackTrace) => AppStateView.error(
          title: 'No se pudo cargar la verificacion',
          message: error.toString(),
        ),
      ),
    );
  }

  Future<void> _submitVerificationRequest(UserProfile profile) async {
    setState(() {
      _isSubmitting = true;
    });

    try {
      await ref.read(profileRepositoryProvider).saveProfile(
            profile.copyWith(nivelVerificacion: 'recibo_pendiente'),
          );
      ref.invalidate(currentUserProfileProvider);
      ref.read(analyticsServiceProvider).logEvent(
        AnalyticsEvents.verificationSubmitted,
        parameters: {
          'previous_level': profile.normalizedVerificationLevel,
          'next_level': 'recibo_pendiente',
        },
      );

      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Solicitud enviada. Tu cuenta quedo en revision basica.'),
        ),
      );
    } catch (error) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo enviar la solicitud: $error')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  String _descriptionForLevel(UserProfile profile) {
    return switch (profile.normalizedVerificationLevel) {
      'recibo_aprobado' =>
        'Tu cuenta ya cuenta con validacion manual. Este es el nivel mas alto contemplado en el MVP.',
      'recibo_pendiente' =>
        'Tu cuenta ya tiene una solicitud de revision enviada. Queda pendiente de validacion por parte del admin.',
      'telefono' =>
        'Tu cuenta ya tiene un nivel base por telefono. Si necesitas soporte manual adicional, puedes solicitar revision basica.',
      _ =>
        'Tu cuenta todavia no tiene un nivel de verificacion registrado. Puedes iniciar una solicitud basica desde esta pantalla.',
    };
  }
}

class _VerificationLevelRow extends StatelessWidget {
  const _VerificationLevelRow({required this.level, required this.label});

  final String level;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 132,
            child: Text(level, style: Theme.of(context).textTheme.labelLarge),
          ),
          Expanded(child: Text(label, style: Theme.of(context).textTheme.bodyMedium)),
        ],
      ),
    );
  }
}