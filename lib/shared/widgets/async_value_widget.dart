import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/widgets/app_error_view.dart';
import '../../core/widgets/app_loading_indicator.dart';

/// Reusable widget that maps a Riverpod [AsyncValue] to loading, error, and
/// data states consistently across features.
class AsyncValueWidget<T> extends StatelessWidget {
  const AsyncValueWidget({
    super.key,
    required this.value,
    required this.data,
    this.loading,
    this.error,
    this.onRetry,
  });

  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final Widget Function()? loading;
  final Widget Function(Object error, StackTrace stackTrace)? error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return value.when(
      data: data,
      loading: loading ?? () => const AppLoadingIndicator(),
      error: error ??
          (err, _) => AppErrorView(
                message: err.toString(),
                onRetry: onRetry,
              ),
    );
  }
}
