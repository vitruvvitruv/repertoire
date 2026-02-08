import '../database.dart';

class PublisherEditionGroup {
  final String publisher;
  final List<EditionRow> editions;

  PublisherEditionGroup({required this.publisher, required this.editions});
}
