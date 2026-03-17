import 'dart:io';

import 'package:flutter/material.dart';

import '../models/property_media_item.dart';
import 'owner_motion.dart';

class OwnerShimmerBox extends StatefulWidget {
  const OwnerShimmerBox({
    super.key,
    required this.height,
    this.width = double.infinity,
    this.radius = 12,
  });

  final double height;
  final double width;
  final double radius;

  @override
  State<OwnerShimmerBox> createState() => _OwnerShimmerBoxState();
}

class _OwnerShimmerBoxState extends State<OwnerShimmerBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))
          ..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _controller.value;
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.radius),
            gradient: LinearGradient(
              begin: Alignment(-1 + (t * 2), -0.3),
              end: Alignment(1 + (t * 2), 0.3),
              colors: const <Color>[
                Color(0xFF181A21),
                Color(0xFF262A36),
                Color(0xFF181A21),
              ],
              stops: const <double>[0.1, 0.5, 0.9],
            ),
          ),
        );
      },
    );
  }
}

class OwnerDeferredReveal extends StatefulWidget {
  const OwnerDeferredReveal({
    super.key,
    required this.child,
    required this.skeleton,
    this.delay = const Duration(milliseconds: 300),
  });

  final Widget child;
  final Widget skeleton;
  final Duration delay;

  @override
  State<OwnerDeferredReveal> createState() => _OwnerDeferredRevealState();
}

class _OwnerDeferredRevealState extends State<OwnerDeferredReveal> {
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(widget.delay, () {
      if (!mounted) return;
      setState(() => _loaded = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = OwnerMotion.reduceMotion(context);
    return AnimatedSwitcher(
      duration: reduceMotion ? Duration.zero : OwnerMotion.medium,
      switchInCurve: OwnerMotion.easeOut,
      switchOutCurve: OwnerMotion.easeOut,
      child: _loaded ? widget.child : widget.skeleton,
    );
  }
}

class OwnerFadeInAssetImage extends StatelessWidget {
  const OwnerFadeInAssetImage({
    super.key,
    required this.assetPath,
    required this.fit,
    required this.height,
    this.width = double.infinity,
    this.borderRadius = 0,
  });

  final String assetPath;
  final BoxFit fit;
  final double height;
  final double width;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final placeholder = OwnerShimmerBox(
      height: height,
      width: width,
      radius: borderRadius,
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Image.asset(
        assetPath,
        fit: fit,
        height: height,
        width: width,
        frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
          if (wasSynchronouslyLoaded || frame != null) {
            return AnimatedOpacity(
              opacity: 1,
              duration: OwnerMotion.short,
              child: child,
            );
          }
          return placeholder;
        },
      ),
    );
  }
}

class OwnerFadeInMediaImage extends StatelessWidget {
  const OwnerFadeInMediaImage({
    super.key,
    required this.mediaItem,
    required this.fit,
    required this.height,
    this.width = double.infinity,
    this.borderRadius = 0,
  });

  final PropertyMediaItem mediaItem;
  final BoxFit fit;
  final double height;
  final double width;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final placeholder = OwnerShimmerBox(
      height: height,
      width: width,
      radius: borderRadius,
    );

    final Widget imageWidget = mediaItem.isAsset
        ? Image.asset(
            mediaItem.path,
            fit: fit,
            height: height,
            width: width,
            errorBuilder: (_, __, ___) => placeholder,
          )
        : Image.file(
            File(mediaItem.path),
            fit: fit,
            height: height,
            width: width,
            errorBuilder: (_, __, ___) => placeholder,
          );

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: AnimatedSwitcher(
        duration: OwnerMotion.short,
        child: imageWidget,
      ),
    );
  }
}
