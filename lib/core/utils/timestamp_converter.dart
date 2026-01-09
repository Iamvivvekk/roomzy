import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

// This converter handles mapping between a Dart DateTime and a Firestore Timestamp
class TimestampConverter implements JsonConverter<DateTime, Timestamp> {
  const TimestampConverter();

  @override
  // From Firestore Timestamp to Dart DateTime (when reading data)
  DateTime fromJson(Timestamp timestamp) {
    return timestamp.toDate();
  }

  @override
  // From Dart DateTime to Firestore Timestamp (when writing data)
  Timestamp toJson(DateTime date) => Timestamp.fromDate(date);
}
