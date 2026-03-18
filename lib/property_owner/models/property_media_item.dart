import 'package:flutter/foundation.dart';

enum PropertyMediaSource { asset, file }

@immutable
class PropertyMediaItem {
  const PropertyMediaItem({
    required this.id,
    required this.path,
    required this.source,
  });

  final String id;
  final String path;
  final PropertyMediaSource source;

  bool get isAsset => source == PropertyMediaSource.asset;
  bool get isFile => source == PropertyMediaSource.file;

  PropertyMediaItem copyWith({
    String? id,
    String? path,
    PropertyMediaSource? source,
  }) {
    return PropertyMediaItem(
      id: id ?? this.id,
      path: path ?? this.path,
      source: source ?? this.source,
    );
  }

  factory PropertyMediaItem.asset({
    required String id,
    required String path,
  }) {
    return PropertyMediaItem(
      id: id,
      path: path,
      source: PropertyMediaSource.asset,
    );
  }

  factory PropertyMediaItem.file({
    required String id,
    required String path,
  }) {
    return PropertyMediaItem(
      id: id,
      path: path,
      source: PropertyMediaSource.file,
    );
  }
}
