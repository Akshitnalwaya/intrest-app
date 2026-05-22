import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Safely pops the current route.
///
/// Use this instead of [context.pop()] everywhere in the app.
/// Calling [context.pop()] when there is nothing to pop will crash — this
/// guards against that by checking [GoRouter.canPop] first.
///
/// Example:
/// ```dart
/// onPressed: () => safePop(context),
/// ```
void safePop(BuildContext context) {
  if (GoRouter.of(context).canPop()) {
    context.pop();
  }
}
