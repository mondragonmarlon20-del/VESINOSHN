import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vecino_hn/core/widgets/app_state_view.dart';
import 'package:vecino_hn/features/admin/application/admin_access.dart';
import 'package:vecino_hn/features/admin/data/firestore_admin_audit_log_repository.dart';
import 'package:vecino_hn/features/admin/domain/admin_audit_log_entry.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/moderation/application/moderation_queue_provider.dart';
import 'package:vecino_hn/features/notifications/application/notifications_provider.dart';
import 'package:vecino_hn/features/profile/data/firestore_profile_repository.dart';
import 'package:vecino_hn/features/profile/application/current_user_profile_provider.dart';
import 'package:vecino_hn/features/profile/domain/user_profile.dart';

final pendingVerificationRequestsProvider = FutureProvider<List<UserProfile>>((ref) async {
  return ref.read(profileRepositoryProvider).fetchPendingVerificationRequests();
});

final adminManageableProfilesProvider = FutureProvider<List<UserProfile>>((ref) async {
  return ref.read(profileRepositoryProvider).fetchAdminManageableProfiles();
});

final adminAuditLogProvider = FutureProvider<List<AdminAuditLogEntry>>((ref) async {
  return ref.read(adminAuditLogRepositoryProvider).fetchRecentActions();
});

class AdminDashboardPage extends ConsumerWidget {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessionAsync = ref.watch(sessionControllerProvider);
    final isAdminAsync = ref.watch(currentUserIsAdminProvider);
    final profileAsync = ref.watch(currentUserProfileProvider);
    final moderationQueueAsync = ref.watch(moderationQueueProvider);
    final notificationsAsync = ref.watch(notificationsProvider);
    final pendingVerificationAsync = ref.watch(pendingVerificationRequestsProvider);
    final manageableProfilesAsync = ref.watch(adminManageableProfilesProvider);
    final auditLogAsync = ref.watch(adminAuditLogProvider);

    if (sessionAsync.isLoading || isAdminAsync.isLoading) {
      return const Scaffold(
        body: AppStateView.loading(
          message: 'Cargando panel admin...',
        ),
      );
    }

    if (sessionAsync.hasError) {
      return Scaffold(
        appBar: AppBar(title: const Text('Panel admin')),
        body: AppStateView.error(
          title: 'No se pudo abrir el panel admin',
          message: sessionAsync.error.toString(),
        ),
      );
    }

    final isAdmin = isAdminAsync.value ?? false;
    if (!isAdmin) {
      return Scaffold(
        appBar: AppBar(title: const Text('Panel admin')),
        body: const AppStateView.empty(
          title: 'Acceso restringido',
          message: 'Solo un administrador puede usar este panel.',
        ),
      );
    }

    final session = sessionAsync.value ?? const AppSession();
    final profile = profileAsync.value;
    final moderationCount = moderationQueueAsync.valueOrNull?.length ?? 0;
    final pendingVerificationCount = pendingVerificationAsync.valueOrNull?.length ?? 0;
    final manageableProfilesCount = manageableProfilesAsync.valueOrNull?.length ?? 0;
    final unreadNotifications = notificationsAsync.valueOrNull
            ?.where((item) => !item.leida)
            .length ??
        0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Panel admin'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Control operativo',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            'Vista minima para validar rol, estado de cuenta y accesos criticos del MVP.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _AdminMetricCard(
                title: 'Rol',
                value: _displayValue(profile?.rol, fallback: 'vecino'),
                icon: Icons.verified_user_outlined,
              ),
              _AdminMetricCard(
                title: 'Estado cuenta',
                value: _displayValue(profile?.estadoCuenta, fallback: 'activa'),
                icon: Icons.shield_outlined,
              ),
              _AdminMetricCard(
                title: 'Cola moderacion',
                value: '$moderationCount',
                icon: Icons.gavel_outlined,
              ),
              _AdminMetricCard(
                title: 'Verificaciones pendientes',
                value: '$pendingVerificationCount',
                icon: Icons.badge_outlined,
              ),
              _AdminMetricCard(
                title: 'Usuarios operables',
                value: '$manageableProfilesCount',
                icon: Icons.groups_outlined,
              ),
              _AdminMetricCard(
                title: 'Notificaciones sin leer',
                value: '$unreadNotifications',
                icon: Icons.notifications_active_outlined,
              ),
              _AdminMetricCard(
                title: 'Reputacion actual',
                value: '${profile?.normalizedReputationBase ?? 100}',
                icon: Icons.verified_outlined,
              ),
            ],
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Actividad admin reciente',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Ultimas acciones criticas registradas desde el panel operativo.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  auditLogAsync.when(
                    data: (items) {
                      if (items.isEmpty) {
                        return const AppStateView.empty(
                          title: 'Sin actividad reciente',
                          message: 'Las aprobaciones y cambios de cuenta apareceran aqui.',
                        );
                      }

                      return Column(
                        children: items
                            .map((entry) => Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: _AdminAuditEntryCard(entry: entry),
                                ))
                            .toList(),
                      );
                    },
                    loading: () => const AppStateView.loading(
                      message: 'Cargando actividad admin... ',
                    ),
                    error: (error, stackTrace) => AppStateView.error(
                      title: 'No se pudo cargar la actividad admin',
                      message: error.toString(),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sesion actual',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  _InfoRow(label: 'UID', value: session.authUid ?? 'Sin UID'),
                  _InfoRow(label: 'Nombre', value: session.displayName.isEmpty ? 'Sin nombre' : session.displayName),
                  _InfoRow(label: 'Colonia', value: session.coloniaNombre ?? 'Sin colonia'),
                  _InfoRow(
                    label: 'Verificacion',
                    value: _displayValue(profile?.nivelVerificacion, fallback: 'none'),
                  ),
                  _InfoRow(
                    label: 'Reputacion',
                    value: '${profile?.normalizedReputationBase ?? 100}',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Usuarios operables',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Cambia el estado de cuenta de vecinos no-admin para aplicar restricciones basicas del MVP.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  manageableProfilesAsync.when(
                    data: (items) {
                      if (items.isEmpty) {
                        return const AppStateView.empty(
                          title: 'Sin usuarios operables',
                          message: 'Cuando existan perfiles vecinos o moderadores no-admin, apareceran aqui.',
                        );
                      }

                      return Column(
                        children: items
                            .map((profile) => Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: _ManageableProfileCard(profile: profile),
                                ))
                            .toList(),
                      );
                    },
                    loading: () => const AppStateView.loading(
                      message: 'Cargando usuarios operables...',
                    ),
                    error: (error, stackTrace) => AppStateView.error(
                      title: 'No se pudieron cargar los usuarios',
                      message: error.toString(),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Solicitudes de verificacion',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Revisa cuentas en `recibo_pendiente` y aprueba manualmente el nivel basico del MVP.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  pendingVerificationAsync.when(
                    data: (items) {
                      if (items.isEmpty) {
                        return const AppStateView.empty(
                          title: 'Sin solicitudes pendientes',
                          message: 'Cuando un vecino solicite revision basica, aparecera aqui.',
                        );
                      }

                      return Column(
                        children: items
                            .map((profile) => Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: _PendingVerificationCard(profile: profile),
                                ))
                            .toList(),
                      );
                    },
                    loading: () => const AppStateView.loading(
                      message: 'Cargando solicitudes de verificacion...',
                    ),
                    error: (error, stackTrace) => AppStateView.error(
                      title: 'No se pudieron cargar las solicitudes',
                      message: error.toString(),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Accesos rapidos',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: () => context.push('/moderation'),
                    icon: const Icon(Icons.gavel_outlined),
                    label: const Text('Abrir cola de moderacion'),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => context.push('/notifications'),
                    icon: const Icon(Icons.notifications_none),
                    label: const Text('Abrir notificaciones'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static String _displayValue(String? value, {required String fallback}) {
    final normalized = value?.trim();
    if (normalized == null || normalized.isEmpty) {
      return fallback;
    }

    return normalized;
  }
}

class _AdminMetricCard extends StatelessWidget {
  const _AdminMetricCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  final String title;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon),
              const SizedBox(height: 12),
              Text(title, style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: 4),
              Text(value, style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelLarge,
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }
}

class _AdminAuditEntryCard extends StatelessWidget {
  const _AdminAuditEntryCard({required this.entry});

  final AdminAuditLogEntry entry;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    entry.summary,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                Text(entry.createdAtLabel, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
            const SizedBox(height: 8),
            _InfoRow(label: 'Accion', value: entry.action),
            _InfoRow(label: 'Actor', value: entry.actorUid),
            _InfoRow(label: 'Objetivo', value: entry.targetUid),
          ],
        ),
      ),
    );
  }
}

class _PendingVerificationCard extends ConsumerStatefulWidget {
  const _PendingVerificationCard({required this.profile});

  final UserProfile profile;

  @override
  ConsumerState<_PendingVerificationCard> createState() => _PendingVerificationCardState();
}

class _PendingVerificationCardState extends ConsumerState<_PendingVerificationCard> {
  bool _isSubmitting = false;

  Future<void> _approve() async {
    setState(() {
      _isSubmitting = true;
    });

    try {
      await ref.read(profileRepositoryProvider).approveVerificationRequest(
            uid: widget.profile.uid,
          );
      await ref.read(adminAuditLogRepositoryProvider).recordAction(
            actorUid: ref.read(sessionControllerProvider).value?.authUid ?? 'unknown',
            action: 'approve_verification',
            targetUid: widget.profile.uid,
            targetType: 'user_profile',
            summary: 'Aprobacion manual de verificacion basica.',
            details: {
              'new_level': 'recibo_aprobado',
            },
          );
      ref.invalidate(pendingVerificationRequestsProvider);
      ref.invalidate(adminManageableProfilesProvider);

      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Verificacion aprobada para ${widget.profile.nombre ?? widget.profile.uid}.',
          ),
        ),
      );
    } catch (error) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo aprobar la solicitud: $error')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final displayName = [widget.profile.nombre, widget.profile.apellido]
        .whereType<String>()
        .where((value) => value.trim().isNotEmpty)
        .join(' ');

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              displayName.isEmpty ? widget.profile.uid : displayName,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            _InfoRow(label: 'UID', value: widget.profile.uid),
            _InfoRow(
              label: 'Colonia',
              value: AdminDashboardPage._displayValue(
                widget.profile.coloniaNombre,
                fallback: 'Sin colonia',
              ),
            ),
            _InfoRow(
              label: 'Nivel actual',
              value: widget.profile.verificationBadgeLabel,
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: _isSubmitting ? null : _approve,
              icon: _isSubmitting
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.verified_outlined),
              label: Text(_isSubmitting ? 'Aprobando...' : 'Aprobar verificacion'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ManageableProfileCard extends ConsumerStatefulWidget {
  const _ManageableProfileCard({required this.profile});

  final UserProfile profile;

  @override
  ConsumerState<_ManageableProfileCard> createState() => _ManageableProfileCardState();
}

class _ManageableProfileCardState extends ConsumerState<_ManageableProfileCard> {
  bool _isSubmitting = false;

  Future<void> _updateState(String estadoCuenta) async {
    setState(() {
      _isSubmitting = true;
    });

    try {
      await ref.read(profileRepositoryProvider).updateAccountState(
            uid: widget.profile.uid,
            estadoCuenta: estadoCuenta,
          );
      await ref.read(adminAuditLogRepositoryProvider).recordAction(
            actorUid: ref.read(sessionControllerProvider).value?.authUid ?? 'unknown',
            action: 'update_account_state',
            targetUid: widget.profile.uid,
            targetType: 'user_profile',
            summary: 'Cambio de estado de cuenta en panel admin.',
            details: {
              'new_state': estadoCuenta,
            },
          );
      ref.invalidate(adminManageableProfilesProvider);

      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Estado de cuenta actualizado a $estadoCuenta para ${widget.profile.nombre ?? widget.profile.uid}.',
          ),
        ),
      );
    } catch (error) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo actualizar el estado: $error')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final displayName = [widget.profile.nombre, widget.profile.apellido]
        .whereType<String>()
        .where((value) => value.trim().isNotEmpty)
        .join(' ');

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              displayName.isEmpty ? widget.profile.uid : displayName,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            _InfoRow(label: 'UID', value: widget.profile.uid),
            _InfoRow(
              label: 'Rol',
              value: AdminDashboardPage._displayValue(widget.profile.rol, fallback: 'vecino'),
            ),
            _InfoRow(
              label: 'Colonia',
              value: AdminDashboardPage._displayValue(
                widget.profile.coloniaNombre,
                fallback: 'Sin colonia',
              ),
            ),
            _InfoRow(
              label: 'Estado actual',
              value: widget.profile.normalizedEstadoCuenta,
            ),
            _InfoRow(
              label: 'Reputacion',
              value: '${widget.profile.normalizedReputationBase}',
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _AccountStateButton(
                  label: 'Activa',
                  isSelected: widget.profile.normalizedEstadoCuenta == 'activa',
                  onPressed: _isSubmitting ? null : () => _updateState('activa'),
                ),
                _AccountStateButton(
                  label: 'Limitada',
                  isSelected: widget.profile.normalizedEstadoCuenta == 'limitada',
                  onPressed: _isSubmitting ? null : () => _updateState('limitada'),
                ),
                _AccountStateButton(
                  label: 'Suspendida',
                  isSelected: widget.profile.normalizedEstadoCuenta == 'suspendida',
                  onPressed: _isSubmitting ? null : () => _updateState('suspendida'),
                ),
                _AccountStateButton(
                  label: 'Baneada',
                  isSelected: widget.profile.normalizedEstadoCuenta == 'baneada',
                  onPressed: _isSubmitting ? null : () => _updateState('baneada'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AccountStateButton extends StatelessWidget {
  const _AccountStateButton({
    required this.label,
    required this.isSelected,
    required this.onPressed,
  });

  final String label;
  final bool isSelected;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    if (isSelected) {
      return FilledButton.tonal(onPressed: onPressed, child: Text(label));
    }

    return OutlinedButton(onPressed: onPressed, child: Text(label));
  }
}