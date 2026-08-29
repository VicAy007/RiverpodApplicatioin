import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';

/// Widget générique qui factorise l'affichage des 3 états d'un AsyncValue
/// (loading / data / error), pour ne pas dupliquer ce code dans chaque écran.
class AsyncValueView<T> extends StatelessWidget {
  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final String emptyMessage;
  final VoidCallback? onRetry;

  const AsyncValueView({
    super.key,
    required this.value,
    required this.data,
    this.emptyMessage = 'Aucune donnée disponible.',
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return value.when(
      loading: () => const Center(
        child: Padding(
          padding: EdgeInsets.all(32.0),
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      ),
      error: (error, stackTrace) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, color: AppColors.error, size: 40),
              const SizedBox(height: 12),
              Text(
                'Une erreur est survenue : $error',
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.error),
              ),
              if (onRetry != null) ...[
                const SizedBox(height: 12),
                ElevatedButton(onPressed: onRetry, child: const Text('Réessayer')),
              ],
            ],
          ),
        ),
      ),
      data: (value) {
        return data(value);
      },
    );
  }
}

/// Simple AsyncValue re-export helper (import shortcut) to avoid importing
/// riverpod directly in every screen just for the type.
