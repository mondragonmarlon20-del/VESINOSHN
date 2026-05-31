import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/core/analytics/analytics_events.dart';
import 'package:vecino_hn/core/analytics/analytics_service.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/feed/application/feed_provider.dart';
import 'package:vecino_hn/features/profile/application/current_user_profile_provider.dart';
import 'package:vecino_hn/features/posts/data/alert_post_policy.dart';
import 'package:vecino_hn/features/posts/data/firestore_post_repository.dart';
import 'package:vecino_hn/features/posts/data/isar_post_draft_repository.dart';
import 'package:vecino_hn/features/posts/domain/create_post_input.dart';
import 'package:vecino_hn/features/posts/domain/post_draft.dart';

class CreatePostPage extends ConsumerStatefulWidget {
  const CreatePostPage({super.key});

  @override
  ConsumerState<CreatePostPage> createState() => _CreatePostPageState();
}

class _CreatePostPageState extends ConsumerState<CreatePostPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();
  PostCategory _selectedType = PostCategory.alerta;
  bool _isUrgent = false;
  bool _isSubmitting = false;
  bool _isRestoringDraft = true;
  Timer? _draftSaveDebounce;

  @override
  void initState() {
    super.initState();
    _titleController.addListener(_scheduleDraftSave);
    _bodyController.addListener(_scheduleDraftSave);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _restoreDraft();
    });
  }

  @override
  void dispose() {
    _draftSaveDebounce?.cancel();
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(sessionControllerProvider).value ?? const AppSession();
    final currentProfile = ref.watch(currentUserProfileProvider).value;
    final createRestriction = currentProfile?.createPostRestrictionMessage;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nueva publicacion'),
        actions: [
          IconButton(
            onPressed: _discardDraft,
            tooltip: 'Descartar borrador',
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (_isRestoringDraft) ...[
                const LinearProgressIndicator(),
                const SizedBox(height: 16),
              ],
              if (createRestriction != null) ...[
                Card(
                  color: Theme.of(context).colorScheme.errorContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(createRestriction),
                  ),
                ),
                const SizedBox(height: 16),
              ],
              Text(
                session.coloniaNombre == null
                    ? 'Publicaras en tu colonia asignada.'
                    : 'Publicaras en ${session.coloniaNombre}.',
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<PostCategory>(
                initialValue: _selectedType,
                decoration: const InputDecoration(
                  labelText: 'Categoria',
                  border: OutlineInputBorder(),
                ),
                items: PostCategory.values
                    .map(
                      (type) => DropdownMenuItem(
                        value: type,
                        child: Text(_labelForType(type)),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value == null) {
                    return;
                  }
                  setState(() {
                    _selectedType = value;
                    if (_selectedType != PostCategory.alerta) {
                      _isUrgent = false;
                    }
                  });
                  _scheduleDraftSave();
                },
              ),
              if (_selectedType == PostCategory.alerta) ...[
                const SizedBox(height: 12),
                Card(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  child: const Padding(
                    padding: EdgeInsets.all(12),
                    child: Text(
                      'Politica minima de alertas: usa esta categoria solo para incidentes reales. El MVP limita a 2 alertas por hora por usuario en la misma colonia.',
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 16),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Titulo',
                  border: OutlineInputBorder(),
                ),
                maxLength: 80,
                validator: _validateTitle,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _bodyController,
                decoration: const InputDecoration(
                  labelText: 'Que esta pasando?',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                maxLines: 6,
                minLines: 4,
                maxLength: 400,
                validator: _validateBody,
              ),
              const SizedBox(height: 8),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Marcar como urgente'),
                subtitle: Text(
                  _selectedType == PostCategory.alerta
                      ? 'Usalo solo para alertas o situaciones que requieren atencion rapida.'
                      : 'Disponible solo para publicaciones tipo alerta.',
                ),
                value: _isUrgent,
                onChanged: _selectedType == PostCategory.alerta
                    ? (value) {
                        setState(() {
                          _isUrgent = value;
                        });
                        _scheduleDraftSave();
                      }
                    : null,
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _isSubmitting || createRestriction != null
                    ? null
                    : () => _submit(session),
                child: Text(_isSubmitting ? 'Publicando...' : 'Publicar'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? _validateTitle(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Escribe un titulo';
    }
    if (value.trim().length < 5) {
      return 'El titulo esta muy corto';
    }
    return null;
  }

  String? _validateBody(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Escribe un detalle';
    }
    if (value.trim().length < 10) {
      return 'Agrega un poco mas de contexto';
    }
    return null;
  }

  Future<void> _submit(AppSession session) async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final uid = session.authUid;
    final coloniaId = session.coloniaId;
    final coloniaNombre = session.coloniaNombre;
    if (uid == null || uid.isEmpty || coloniaId == null || coloniaId.isEmpty || coloniaNombre == null || coloniaNombre.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo identificar tu sesion o colonia.')),
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    try {
      final result = await ref.read(postRepositoryProvider).createPost(
            CreatePostInput(
              uid: uid,
              coloniaId: coloniaId,
              coloniaNombre: coloniaNombre,
              autor: session.displayName.isEmpty ? 'Vecino verificado' : session.displayName,
              titulo: _titleController.text,
              texto: _bodyController.text,
              tipo: _selectedType,
              urgente: _isUrgent,
            ),
          );
      await ref.read(postDraftRepositoryProvider).clearDraft(
            uid: uid,
            coloniaId: coloniaId,
          );
      if (!result.isQueued) {
        ref.invalidate(feedProvider);
      }
      ref.read(analyticsServiceProvider).logEvent(
        result.isQueued ? AnalyticsEvents.postQueued : AnalyticsEvents.postCreated,
        parameters: {
          'tipo': _selectedType.name,
          'urgente': _isUrgent,
          'colonia_id': coloniaId,
        },
      );
      if (!mounted) {
        return;
      }
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result.isQueued
                ? 'Publicacion guardada para enviar cuando vuelva la conexion.'
                : 'Publicacion creada.',
          ),
        ),
      );
    } on PostPolicyException catch (error) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.message)),
      );
    } catch (error) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo publicar: $error')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  String _labelForType(PostCategory type) {
    return switch (type) {
      PostCategory.alerta => 'Alerta',
      PostCategory.seguridad => 'Seguridad',
      PostCategory.recomienda => 'Recomendacion',
      PostCategory.clasificado => 'Clasificado',
      PostCategory.comunidad => 'Comunidad',
    };
  }

  Future<void> _restoreDraft() async {
    final session = await ref.read(sessionControllerProvider.future);
    final uid = session.authUid;
    final coloniaId = session.coloniaId;
    if (uid == null || uid.isEmpty || coloniaId == null || coloniaId.isEmpty) {
      if (mounted) {
        setState(() {
          _isRestoringDraft = false;
        });
      }
      return;
    }

    final draft = await ref.read(postDraftRepositoryProvider).fetchDraft(
          uid: uid,
          coloniaId: coloniaId,
        );

    if (!mounted) {
      return;
    }

    if (draft != null) {
      _titleController.text = draft.titulo;
      _bodyController.text = draft.texto;
      _selectedType = draft.tipo;
      _isUrgent = draft.urgente;
    }

    setState(() {
      _isRestoringDraft = false;
    });
  }

  void _scheduleDraftSave() {
    if (_isRestoringDraft) {
      return;
    }

    _draftSaveDebounce?.cancel();
    _draftSaveDebounce = Timer(const Duration(milliseconds: 250), () {
      _persistDraft();
    });
  }

  Future<void> _persistDraft() async {
    final session = await ref.read(sessionControllerProvider.future);
    final uid = session.authUid;
    final coloniaId = session.coloniaId;
    final coloniaNombre = session.coloniaNombre;
    if (uid == null || uid.isEmpty || coloniaId == null || coloniaId.isEmpty || coloniaNombre == null || coloniaNombre.isEmpty) {
      return;
    }

    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();
    if (title.isEmpty && body.isEmpty) {
      await ref.read(postDraftRepositoryProvider).clearDraft(
            uid: uid,
            coloniaId: coloniaId,
          );
      return;
    }

    await ref.read(postDraftRepositoryProvider).saveDraft(
          PostDraft(
            uid: uid,
            coloniaId: coloniaId,
            coloniaNombre: coloniaNombre,
            titulo: title,
            texto: body,
            tipo: _selectedType,
            urgente: _isUrgent,
            updatedAt: DateTime.now(),
          ),
        );
  }

  Future<void> _discardDraft() async {
    final session = await ref.read(sessionControllerProvider.future);
    final uid = session.authUid;
    final coloniaId = session.coloniaId;
    if (uid != null && uid.isNotEmpty && coloniaId != null && coloniaId.isNotEmpty) {
      await ref.read(postDraftRepositoryProvider).clearDraft(
            uid: uid,
            coloniaId: coloniaId,
          );
    }

    if (!mounted) {
      return;
    }

    setState(() {
      _titleController.clear();
      _bodyController.clear();
      _selectedType = PostCategory.alerta;
      _isUrgent = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Borrador descartado.')),
    );
  }
}