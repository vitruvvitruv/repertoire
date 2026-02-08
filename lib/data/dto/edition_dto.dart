class EditionDto {
  final String title;
  final String publisher;
  final String? editor;
  final int? composerId;
  final bool isSammelausgabe;
  final bool isUrtext;

  EditionDto({
    required this.title,
    required this.publisher,
    this.editor,
    this.composerId,
    required this.isSammelausgabe,
    required this.isUrtext,
  });
}

//TODO ComposerID
