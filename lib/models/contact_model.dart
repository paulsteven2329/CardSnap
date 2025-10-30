// ignore: depend_on_referenced_packages
import 'package:hive/hive.dart';

part 'contact_model.g.dart';

@HiveType(typeId: 0)
class Contact extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String rawText;

  Contact({
    required this.id,
    required this.rawText,
  });
}