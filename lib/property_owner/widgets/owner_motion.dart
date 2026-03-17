import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OwnerMotion {
  const OwnerMotion._();

  static const Duration short = Duration(milliseconds: 180);
  static const Duration medium = Duration(milliseconds: 280);
  static const Duration emphasis = Duration(milliseconds: 420);

  static const Curve easeOut = Curves.easeOutCubic;
  static const Curve spring = Curves.easeOutBack;

  static bool reduceMotion(BuildContext context) {
    final mediaQuery = MediaQuery.maybeOf(context);
    return mediaQuery?.disableAnimations ?? mediaQuery?.accessibleNavigation ?? false;
  }
}

class OwnerEntrance extends StatefulWidget {
  const OwnerEntrance({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.offsetY = 12,
  });

  final Widget child;
  final Duration delay;
  final double offsetY;

  @override
  State<OwnerEntrance> createState() => _OwnerEntranceState();
}

class _OwnerEntranceState extends State<OwnerEntrance> {
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(widget.delay, () {
      if (!mounted) return;
      setState(() => _visible = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = OwnerMotion.reduceMotion(context);
    final duration = reduceMotion ? Duration.zero : OwnerMotion.medium;
    return AnimatedSlide(
      duration: duration,
      curve: OwnerMotion.easeOut,
      offset: _visible ? Offset.zero : Offset(0, widget.offsetY / 100),
      child: AnimatedOpacity(
        duration: duration,
        curve: OwnerMotion.easeOut,
        opacity: _visible ? 1 : 0,
        child: widget.child,
      ),
    );
  }
}

class OwnerPressable extends StatefulWidget {
  const OwnerPressable({
    super.key,
    required this.child,
    this.onTap,
    this.haptic = true,
  });

  final Widget child;
  final VoidCallback? onTap;
  final bool haptic;

  @override
  State<OwnerPressable> createState() => _OwnerPressableState();
}

class _OwnerPressableState extends State<OwnerPressable> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (!mounted) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = OwnerMotion.reduceMotion(context);
    return GestureDetector(
      onTapDown: (_) => _setPressed(true),
      onTapUp: (_) => _setPressed(false),
      onTapCancel: () => _setPressed(false),
      onTap: widget.onTap == null
          ? null
          : () {
              if (widget.haptic) {
                HapticFeedback.selectionClick();
              }
              widget.onTap?.call();
            },
      child: AnimatedScale(
        duration: reduceMotion ? Duration.zero : OwnerMotion.short,
        curve: OwnerMotion.easeOut,
        scale: _pressed ? 0.98 : 1,
        child: AnimatedContainer(
          duration: reduceMotion ? Duration.zero : OwnerMotion.short,
          curve: OwnerMotion.easeOut,
          decoration: BoxDecoration(
            boxShadow: _pressed
                ? const <BoxShadow>[]
                : const <BoxShadow>[
                    BoxShadow(
                      color: Color(0x22000000),
                      blurRadius: 16,
                      offset: Offset(0, 8),
                    ),
                  ],
          ),
          child: widget.child,
        ),
      ),
    );
  }
}
