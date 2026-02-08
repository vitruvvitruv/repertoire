import '../enums/epoch.dart';

class ComposerDto {
  final String name;
  final String firstName;
  final int? birthYear;
  final int? deathYear;
  final Epoch? epoch;

  ComposerDto({
    required this.name,
    required this.firstName,
    this.birthYear,
    this.deathYear,
    this.epoch,
  });
}
