part of '../widgets.dart';

/// Conditional render based on the signed-in user's permissions list.
///
/// The user's flat permission slugs (e.g. `item.read`, `item.create`) come
/// from `UserResource.permissions` on the API. Mobile only uses them to hide
/// UI affordances — the server still enforces every action.
///
///   IfCan(
///     'item.delete',
///     child: ButtonBorderedWidget(
///       onPressed: _delete,
///       label: LocaleKeys.delete.tr(),
///     ),
///   )
///
/// Use [otherwise] to render a fallback (a "Read-only" badge, a disabled
/// button stub, etc.) when the permission is missing.
///
/// Pass [anyOf] for "show if user has ANY of these permissions"
/// (e.g. show edit menu if they can update OR delete).
class IfCan extends ConsumerWidget {
  const IfCan(
    this.permission, {
    super.key,
    required this.child,
    this.otherwise,
  }) : anyOf = const [];

  /// Show [child] if the user holds ANY of the listed permissions.
  const IfCan.anyOf(
    this.anyOf, {
    super.key,
    required this.child,
    this.otherwise,
  }) : permission = '';

  /// Single permission required to render [child].
  final String permission;

  /// Multiple permissions where ANY one grants access.
  final List<String> anyOf;
  final Widget child;
  final Widget? otherwise;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(sessionStateProvider)?.user;
    if (user == null) return otherwise ?? const SizedBox.shrink();

    final allowed = anyOf.isNotEmpty
        ? anyOf.any(user.can)
        : permission.isNotEmpty && user.can(permission);

    return allowed ? child : (otherwise ?? const SizedBox.shrink());
  }
}
