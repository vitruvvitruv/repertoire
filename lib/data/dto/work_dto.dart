import '../enums/work_status.dart';

class WorkDto {
  final String title;
  final int? composerId;
  final String? opus;
  final String? key;
  final String? movements;
  final int? lastPracticedYear;
  final WorkStatus status;

  WorkDto({
    required this.title,
    this.composerId,
    this.opus,
    this.key,
    this.movements,
    this.lastPracticedYear,
    required this.status,
  });
}
