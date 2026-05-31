import 'package:flutter/material.dart';

class AppStateView extends StatelessWidget {
  const AppStateView.loading({super.key, this.message})
      : kind = AppStateKind.loading,
        title = null,
        actionLabel = null,
        onAction = null;

  const AppStateView.empty({
    super.key,
    required this.title,
    this.message,
    this.actionLabel,
    this.onAction,
  }) : kind = AppStateKind.empty;

  const AppStateView.error({
    super.key,
    required this.title,
    this.message,
    this.actionLabel,
    this.onAction,
  }) : kind = AppStateKind.error;

  final AppStateKind kind;
  final String? title;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (kind == AppStateKind.loading) ...[
              const CircularProgressIndicator(),
              if (message != null) ...[
                const SizedBox(height: 16),
                Text(message!, textAlign: TextAlign.center),
              ],
            ] else ...[
              Text(
                title ?? '',
                style: theme.textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              if (message != null) ...[
                const SizedBox(height: 8),
                Text(
                  message!,
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
              ],
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: onAction,
                  child: Text(actionLabel!),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

enum AppStateKind {
  loading,
  empty,
  error,
}
