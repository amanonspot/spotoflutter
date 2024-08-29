// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';

class SeatSelectionLayoutModel {
  final int           rows;
  final int           cols;
  final List<String> seatTypes;
  final int          theaterId;
  final int          gap;
  final int          gapColIndex;
  final List<int>    rowBreaks;
  SeatSelectionLayoutModel({
    required this.rows,
    required this.cols,
    required this.seatTypes,
    required this.theaterId,
    required this.gap,
    required this.gapColIndex,
    required this.rowBreaks,
  });

  SeatSelectionLayoutModel copyWith({
    int? rows,
    int? cols,
    List<String>? seatTypes,
    int? theaterId,
    int? gap,
    int? gapColIndex,
    List<int>? rowBreaks,
  }) {
    return SeatSelectionLayoutModel(
      rows: rows ?? this.rows,
      cols: cols ?? this.cols,
      seatTypes: seatTypes ?? this.seatTypes,
      theaterId: theaterId ?? this.theaterId,
      gap: gap ?? this.gap,
      gapColIndex: gapColIndex ?? this.gapColIndex,
      rowBreaks: rowBreaks ?? this.rowBreaks,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rows': rows,
      'cols': cols,
      'seatTypes': seatTypes,
      'theaterId': theaterId,
      'gap': gap,
      'gapColIndex': gapColIndex,
      'rowBreaks': rowBreaks,
    };
  }

  factory SeatSelectionLayoutModel.fromMap(Map<String, dynamic> map) {
    return SeatSelectionLayoutModel(
      rows: map['rows'] as int,
      cols: map['cols'] as int,
      seatTypes: List<String>.from((map['seatTypes'] as List<String>)),
      theaterId: map['theaterId'] as int,
      gap: map['gap'] as int,
      gapColIndex: map['gapColIndex'] as int,
      rowBreaks: List<int>.from((map['rowBreaks'] as List<int>)),
    );
  }

  String toJson() => json.encode(toMap());

  factory SeatSelectionLayoutModel.fromJson(String source) => SeatSelectionLayoutModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'SeatSelectionLayoutModel(rows: $rows, cols: $cols, seatTypes: $seatTypes, theaterId: $theaterId, gap: $gap, gapColIndex: $gapColIndex, rowBreaks: $rowBreaks)';
  }

  @override
  bool operator ==(covariant SeatSelectionLayoutModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.rows == rows &&
      other.cols == cols &&
      listEquals(other.seatTypes, seatTypes) &&
      other.theaterId == theaterId &&
      other.gap == gap &&
      other.gapColIndex == gapColIndex &&
      listEquals(other.rowBreaks, rowBreaks);
  }

  @override
  int get hashCode {
    return rows.hashCode ^
      cols.hashCode ^
      seatTypes.hashCode ^
      theaterId.hashCode ^
      gap.hashCode ^
      gapColIndex.hashCode ^
      rowBreaks.hashCode;
  }
}
