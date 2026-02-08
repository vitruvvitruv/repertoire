// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $ComposersTable extends Composers
    with TableInfo<$ComposersTable, ComposerRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ComposersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _firstNameMeta = const VerificationMeta(
    'firstName',
  );
  @override
  late final GeneratedColumn<String> firstName = GeneratedColumn<String>(
    'first_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _birthYearMeta = const VerificationMeta(
    'birthYear',
  );
  @override
  late final GeneratedColumn<int> birthYear = GeneratedColumn<int>(
    'birth_year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deathYearMeta = const VerificationMeta(
    'deathYear',
  );
  @override
  late final GeneratedColumn<int> deathYear = GeneratedColumn<int>(
    'death_year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Epoch?, String> epoch =
      GeneratedColumn<String>(
        'epoch',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Epoch?>($ComposersTable.$converterepochn);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    firstName,
    birthYear,
    deathYear,
    epoch,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'composers';
  @override
  VerificationContext validateIntegrity(
    Insertable<ComposerRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('first_name')) {
      context.handle(
        _firstNameMeta,
        firstName.isAcceptableOrUnknown(data['first_name']!, _firstNameMeta),
      );
    } else if (isInserting) {
      context.missing(_firstNameMeta);
    }
    if (data.containsKey('birth_year')) {
      context.handle(
        _birthYearMeta,
        birthYear.isAcceptableOrUnknown(data['birth_year']!, _birthYearMeta),
      );
    }
    if (data.containsKey('death_year')) {
      context.handle(
        _deathYearMeta,
        deathYear.isAcceptableOrUnknown(data['death_year']!, _deathYearMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ComposerRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ComposerRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      firstName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}first_name'],
      )!,
      birthYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}birth_year'],
      ),
      deathYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}death_year'],
      ),
      epoch: $ComposersTable.$converterepochn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}epoch'],
        ),
      ),
    );
  }

  @override
  $ComposersTable createAlias(String alias) {
    return $ComposersTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Epoch, String, String> $converterepoch =
      const EnumNameConverter<Epoch>(Epoch.values);
  static JsonTypeConverter2<Epoch?, String?, String?> $converterepochn =
      JsonTypeConverter2.asNullable($converterepoch);
}

class ComposerRow extends DataClass implements Insertable<ComposerRow> {
  final int id;
  final String name;
  final String firstName;
  final int? birthYear;
  final int? deathYear;
  final Epoch? epoch;
  const ComposerRow({
    required this.id,
    required this.name,
    required this.firstName,
    this.birthYear,
    this.deathYear,
    this.epoch,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['first_name'] = Variable<String>(firstName);
    if (!nullToAbsent || birthYear != null) {
      map['birth_year'] = Variable<int>(birthYear);
    }
    if (!nullToAbsent || deathYear != null) {
      map['death_year'] = Variable<int>(deathYear);
    }
    if (!nullToAbsent || epoch != null) {
      map['epoch'] = Variable<String>(
        $ComposersTable.$converterepochn.toSql(epoch),
      );
    }
    return map;
  }

  ComposersCompanion toCompanion(bool nullToAbsent) {
    return ComposersCompanion(
      id: Value(id),
      name: Value(name),
      firstName: Value(firstName),
      birthYear: birthYear == null && nullToAbsent
          ? const Value.absent()
          : Value(birthYear),
      deathYear: deathYear == null && nullToAbsent
          ? const Value.absent()
          : Value(deathYear),
      epoch: epoch == null && nullToAbsent
          ? const Value.absent()
          : Value(epoch),
    );
  }

  factory ComposerRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ComposerRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      firstName: serializer.fromJson<String>(json['firstName']),
      birthYear: serializer.fromJson<int?>(json['birthYear']),
      deathYear: serializer.fromJson<int?>(json['deathYear']),
      epoch: $ComposersTable.$converterepochn.fromJson(
        serializer.fromJson<String?>(json['epoch']),
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'firstName': serializer.toJson<String>(firstName),
      'birthYear': serializer.toJson<int?>(birthYear),
      'deathYear': serializer.toJson<int?>(deathYear),
      'epoch': serializer.toJson<String?>(
        $ComposersTable.$converterepochn.toJson(epoch),
      ),
    };
  }

  ComposerRow copyWith({
    int? id,
    String? name,
    String? firstName,
    Value<int?> birthYear = const Value.absent(),
    Value<int?> deathYear = const Value.absent(),
    Value<Epoch?> epoch = const Value.absent(),
  }) => ComposerRow(
    id: id ?? this.id,
    name: name ?? this.name,
    firstName: firstName ?? this.firstName,
    birthYear: birthYear.present ? birthYear.value : this.birthYear,
    deathYear: deathYear.present ? deathYear.value : this.deathYear,
    epoch: epoch.present ? epoch.value : this.epoch,
  );
  ComposerRow copyWithCompanion(ComposersCompanion data) {
    return ComposerRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      firstName: data.firstName.present ? data.firstName.value : this.firstName,
      birthYear: data.birthYear.present ? data.birthYear.value : this.birthYear,
      deathYear: data.deathYear.present ? data.deathYear.value : this.deathYear,
      epoch: data.epoch.present ? data.epoch.value : this.epoch,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ComposerRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('firstName: $firstName, ')
          ..write('birthYear: $birthYear, ')
          ..write('deathYear: $deathYear, ')
          ..write('epoch: $epoch')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, firstName, birthYear, deathYear, epoch);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ComposerRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.firstName == this.firstName &&
          other.birthYear == this.birthYear &&
          other.deathYear == this.deathYear &&
          other.epoch == this.epoch);
}

class ComposersCompanion extends UpdateCompanion<ComposerRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> firstName;
  final Value<int?> birthYear;
  final Value<int?> deathYear;
  final Value<Epoch?> epoch;
  const ComposersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.firstName = const Value.absent(),
    this.birthYear = const Value.absent(),
    this.deathYear = const Value.absent(),
    this.epoch = const Value.absent(),
  });
  ComposersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String firstName,
    this.birthYear = const Value.absent(),
    this.deathYear = const Value.absent(),
    this.epoch = const Value.absent(),
  }) : name = Value(name),
       firstName = Value(firstName);
  static Insertable<ComposerRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? firstName,
    Expression<int>? birthYear,
    Expression<int>? deathYear,
    Expression<String>? epoch,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (firstName != null) 'first_name': firstName,
      if (birthYear != null) 'birth_year': birthYear,
      if (deathYear != null) 'death_year': deathYear,
      if (epoch != null) 'epoch': epoch,
    });
  }

  ComposersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? firstName,
    Value<int?>? birthYear,
    Value<int?>? deathYear,
    Value<Epoch?>? epoch,
  }) {
    return ComposersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      firstName: firstName ?? this.firstName,
      birthYear: birthYear ?? this.birthYear,
      deathYear: deathYear ?? this.deathYear,
      epoch: epoch ?? this.epoch,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (firstName.present) {
      map['first_name'] = Variable<String>(firstName.value);
    }
    if (birthYear.present) {
      map['birth_year'] = Variable<int>(birthYear.value);
    }
    if (deathYear.present) {
      map['death_year'] = Variable<int>(deathYear.value);
    }
    if (epoch.present) {
      map['epoch'] = Variable<String>(
        $ComposersTable.$converterepochn.toSql(epoch.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ComposersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('firstName: $firstName, ')
          ..write('birthYear: $birthYear, ')
          ..write('deathYear: $deathYear, ')
          ..write('epoch: $epoch')
          ..write(')'))
        .toString();
  }
}

class $EditionsTable extends Editions
    with TableInfo<$EditionsTable, EditionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EditionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _publisherMeta = const VerificationMeta(
    'publisher',
  );
  @override
  late final GeneratedColumn<String> publisher = GeneratedColumn<String>(
    'publisher',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _editorMeta = const VerificationMeta('editor');
  @override
  late final GeneratedColumn<String> editor = GeneratedColumn<String>(
    'editor',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _composerIdMeta = const VerificationMeta(
    'composerId',
  );
  @override
  late final GeneratedColumn<int> composerId = GeneratedColumn<int>(
    'composer_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES composers (id)',
    ),
  );
  static const VerificationMeta _isSammelausgabeMeta = const VerificationMeta(
    'isSammelausgabe',
  );
  @override
  late final GeneratedColumn<bool> isSammelausgabe = GeneratedColumn<bool>(
    'is_sammelausgabe',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_sammelausgabe" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isUrtextMeta = const VerificationMeta(
    'isUrtext',
  );
  @override
  late final GeneratedColumn<bool> isUrtext = GeneratedColumn<bool>(
    'is_urtext',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_urtext" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    publisher,
    editor,
    composerId,
    isSammelausgabe,
    isUrtext,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'editions';
  @override
  VerificationContext validateIntegrity(
    Insertable<EditionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('publisher')) {
      context.handle(
        _publisherMeta,
        publisher.isAcceptableOrUnknown(data['publisher']!, _publisherMeta),
      );
    } else if (isInserting) {
      context.missing(_publisherMeta);
    }
    if (data.containsKey('editor')) {
      context.handle(
        _editorMeta,
        editor.isAcceptableOrUnknown(data['editor']!, _editorMeta),
      );
    }
    if (data.containsKey('composer_id')) {
      context.handle(
        _composerIdMeta,
        composerId.isAcceptableOrUnknown(data['composer_id']!, _composerIdMeta),
      );
    }
    if (data.containsKey('is_sammelausgabe')) {
      context.handle(
        _isSammelausgabeMeta,
        isSammelausgabe.isAcceptableOrUnknown(
          data['is_sammelausgabe']!,
          _isSammelausgabeMeta,
        ),
      );
    }
    if (data.containsKey('is_urtext')) {
      context.handle(
        _isUrtextMeta,
        isUrtext.isAcceptableOrUnknown(data['is_urtext']!, _isUrtextMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EditionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EditionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      publisher: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}publisher'],
      )!,
      editor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}editor'],
      ),
      composerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}composer_id'],
      ),
      isSammelausgabe: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_sammelausgabe'],
      )!,
      isUrtext: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_urtext'],
      )!,
    );
  }

  @override
  $EditionsTable createAlias(String alias) {
    return $EditionsTable(attachedDatabase, alias);
  }
}

class EditionRow extends DataClass implements Insertable<EditionRow> {
  final int id;
  final String title;
  final String publisher;
  final String? editor;
  final int? composerId;
  final bool isSammelausgabe;
  final bool isUrtext;
  const EditionRow({
    required this.id,
    required this.title,
    required this.publisher,
    this.editor,
    this.composerId,
    required this.isSammelausgabe,
    required this.isUrtext,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['publisher'] = Variable<String>(publisher);
    if (!nullToAbsent || editor != null) {
      map['editor'] = Variable<String>(editor);
    }
    if (!nullToAbsent || composerId != null) {
      map['composer_id'] = Variable<int>(composerId);
    }
    map['is_sammelausgabe'] = Variable<bool>(isSammelausgabe);
    map['is_urtext'] = Variable<bool>(isUrtext);
    return map;
  }

  EditionsCompanion toCompanion(bool nullToAbsent) {
    return EditionsCompanion(
      id: Value(id),
      title: Value(title),
      publisher: Value(publisher),
      editor: editor == null && nullToAbsent
          ? const Value.absent()
          : Value(editor),
      composerId: composerId == null && nullToAbsent
          ? const Value.absent()
          : Value(composerId),
      isSammelausgabe: Value(isSammelausgabe),
      isUrtext: Value(isUrtext),
    );
  }

  factory EditionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EditionRow(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      publisher: serializer.fromJson<String>(json['publisher']),
      editor: serializer.fromJson<String?>(json['editor']),
      composerId: serializer.fromJson<int?>(json['composerId']),
      isSammelausgabe: serializer.fromJson<bool>(json['isSammelausgabe']),
      isUrtext: serializer.fromJson<bool>(json['isUrtext']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'publisher': serializer.toJson<String>(publisher),
      'editor': serializer.toJson<String?>(editor),
      'composerId': serializer.toJson<int?>(composerId),
      'isSammelausgabe': serializer.toJson<bool>(isSammelausgabe),
      'isUrtext': serializer.toJson<bool>(isUrtext),
    };
  }

  EditionRow copyWith({
    int? id,
    String? title,
    String? publisher,
    Value<String?> editor = const Value.absent(),
    Value<int?> composerId = const Value.absent(),
    bool? isSammelausgabe,
    bool? isUrtext,
  }) => EditionRow(
    id: id ?? this.id,
    title: title ?? this.title,
    publisher: publisher ?? this.publisher,
    editor: editor.present ? editor.value : this.editor,
    composerId: composerId.present ? composerId.value : this.composerId,
    isSammelausgabe: isSammelausgabe ?? this.isSammelausgabe,
    isUrtext: isUrtext ?? this.isUrtext,
  );
  EditionRow copyWithCompanion(EditionsCompanion data) {
    return EditionRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      publisher: data.publisher.present ? data.publisher.value : this.publisher,
      editor: data.editor.present ? data.editor.value : this.editor,
      composerId: data.composerId.present
          ? data.composerId.value
          : this.composerId,
      isSammelausgabe: data.isSammelausgabe.present
          ? data.isSammelausgabe.value
          : this.isSammelausgabe,
      isUrtext: data.isUrtext.present ? data.isUrtext.value : this.isUrtext,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EditionRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('publisher: $publisher, ')
          ..write('editor: $editor, ')
          ..write('composerId: $composerId, ')
          ..write('isSammelausgabe: $isSammelausgabe, ')
          ..write('isUrtext: $isUrtext')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    publisher,
    editor,
    composerId,
    isSammelausgabe,
    isUrtext,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EditionRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.publisher == this.publisher &&
          other.editor == this.editor &&
          other.composerId == this.composerId &&
          other.isSammelausgabe == this.isSammelausgabe &&
          other.isUrtext == this.isUrtext);
}

class EditionsCompanion extends UpdateCompanion<EditionRow> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> publisher;
  final Value<String?> editor;
  final Value<int?> composerId;
  final Value<bool> isSammelausgabe;
  final Value<bool> isUrtext;
  const EditionsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.publisher = const Value.absent(),
    this.editor = const Value.absent(),
    this.composerId = const Value.absent(),
    this.isSammelausgabe = const Value.absent(),
    this.isUrtext = const Value.absent(),
  });
  EditionsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String publisher,
    this.editor = const Value.absent(),
    this.composerId = const Value.absent(),
    this.isSammelausgabe = const Value.absent(),
    this.isUrtext = const Value.absent(),
  }) : title = Value(title),
       publisher = Value(publisher);
  static Insertable<EditionRow> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? publisher,
    Expression<String>? editor,
    Expression<int>? composerId,
    Expression<bool>? isSammelausgabe,
    Expression<bool>? isUrtext,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (publisher != null) 'publisher': publisher,
      if (editor != null) 'editor': editor,
      if (composerId != null) 'composer_id': composerId,
      if (isSammelausgabe != null) 'is_sammelausgabe': isSammelausgabe,
      if (isUrtext != null) 'is_urtext': isUrtext,
    });
  }

  EditionsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? publisher,
    Value<String?>? editor,
    Value<int?>? composerId,
    Value<bool>? isSammelausgabe,
    Value<bool>? isUrtext,
  }) {
    return EditionsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      publisher: publisher ?? this.publisher,
      editor: editor ?? this.editor,
      composerId: composerId ?? this.composerId,
      isSammelausgabe: isSammelausgabe ?? this.isSammelausgabe,
      isUrtext: isUrtext ?? this.isUrtext,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (publisher.present) {
      map['publisher'] = Variable<String>(publisher.value);
    }
    if (editor.present) {
      map['editor'] = Variable<String>(editor.value);
    }
    if (composerId.present) {
      map['composer_id'] = Variable<int>(composerId.value);
    }
    if (isSammelausgabe.present) {
      map['is_sammelausgabe'] = Variable<bool>(isSammelausgabe.value);
    }
    if (isUrtext.present) {
      map['is_urtext'] = Variable<bool>(isUrtext.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EditionsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('publisher: $publisher, ')
          ..write('editor: $editor, ')
          ..write('composerId: $composerId, ')
          ..write('isSammelausgabe: $isSammelausgabe, ')
          ..write('isUrtext: $isUrtext')
          ..write(')'))
        .toString();
  }
}

class $WorksTable extends Works with TableInfo<$WorksTable, WorkRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _composerIdMeta = const VerificationMeta(
    'composerId',
  );
  @override
  late final GeneratedColumn<int> composerId = GeneratedColumn<int>(
    'composer_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES composers (id)',
    ),
  );
  static const VerificationMeta _opusMeta = const VerificationMeta('opus');
  @override
  late final GeneratedColumn<String> opus = GeneratedColumn<String>(
    'opus',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _movementsMeta = const VerificationMeta(
    'movements',
  );
  @override
  late final GeneratedColumn<String> movements = GeneratedColumn<String>(
    'movements',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastPracticedYearMeta = const VerificationMeta(
    'lastPracticedYear',
  );
  @override
  late final GeneratedColumn<int> lastPracticedYear = GeneratedColumn<int>(
    'last_practiced_year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<WorkStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('repertoire'),
      ).withConverter<WorkStatus>($WorksTable.$converterstatus);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    composerId,
    opus,
    key,
    movements,
    lastPracticedYear,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'works';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('composer_id')) {
      context.handle(
        _composerIdMeta,
        composerId.isAcceptableOrUnknown(data['composer_id']!, _composerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_composerIdMeta);
    }
    if (data.containsKey('opus')) {
      context.handle(
        _opusMeta,
        opus.isAcceptableOrUnknown(data['opus']!, _opusMeta),
      );
    }
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    }
    if (data.containsKey('movements')) {
      context.handle(
        _movementsMeta,
        movements.isAcceptableOrUnknown(data['movements']!, _movementsMeta),
      );
    }
    if (data.containsKey('last_practiced_year')) {
      context.handle(
        _lastPracticedYearMeta,
        lastPracticedYear.isAcceptableOrUnknown(
          data['last_practiced_year']!,
          _lastPracticedYearMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      composerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}composer_id'],
      )!,
      opus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}opus'],
      ),
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      ),
      movements: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}movements'],
      ),
      lastPracticedYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_practiced_year'],
      ),
      status: $WorksTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
    );
  }

  @override
  $WorksTable createAlias(String alias) {
    return $WorksTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<WorkStatus, String, String> $converterstatus =
      const EnumNameConverter<WorkStatus>(WorkStatus.values);
}

class WorkRow extends DataClass implements Insertable<WorkRow> {
  final int id;
  final String title;
  final int composerId;
  final String? opus;
  final String? key;
  final String? movements;
  final int? lastPracticedYear;
  final WorkStatus status;
  const WorkRow({
    required this.id,
    required this.title,
    required this.composerId,
    this.opus,
    this.key,
    this.movements,
    this.lastPracticedYear,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['composer_id'] = Variable<int>(composerId);
    if (!nullToAbsent || opus != null) {
      map['opus'] = Variable<String>(opus);
    }
    if (!nullToAbsent || key != null) {
      map['key'] = Variable<String>(key);
    }
    if (!nullToAbsent || movements != null) {
      map['movements'] = Variable<String>(movements);
    }
    if (!nullToAbsent || lastPracticedYear != null) {
      map['last_practiced_year'] = Variable<int>(lastPracticedYear);
    }
    {
      map['status'] = Variable<String>(
        $WorksTable.$converterstatus.toSql(status),
      );
    }
    return map;
  }

  WorksCompanion toCompanion(bool nullToAbsent) {
    return WorksCompanion(
      id: Value(id),
      title: Value(title),
      composerId: Value(composerId),
      opus: opus == null && nullToAbsent ? const Value.absent() : Value(opus),
      key: key == null && nullToAbsent ? const Value.absent() : Value(key),
      movements: movements == null && nullToAbsent
          ? const Value.absent()
          : Value(movements),
      lastPracticedYear: lastPracticedYear == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPracticedYear),
      status: Value(status),
    );
  }

  factory WorkRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkRow(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      composerId: serializer.fromJson<int>(json['composerId']),
      opus: serializer.fromJson<String?>(json['opus']),
      key: serializer.fromJson<String?>(json['key']),
      movements: serializer.fromJson<String?>(json['movements']),
      lastPracticedYear: serializer.fromJson<int?>(json['lastPracticedYear']),
      status: $WorksTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'composerId': serializer.toJson<int>(composerId),
      'opus': serializer.toJson<String?>(opus),
      'key': serializer.toJson<String?>(key),
      'movements': serializer.toJson<String?>(movements),
      'lastPracticedYear': serializer.toJson<int?>(lastPracticedYear),
      'status': serializer.toJson<String>(
        $WorksTable.$converterstatus.toJson(status),
      ),
    };
  }

  WorkRow copyWith({
    int? id,
    String? title,
    int? composerId,
    Value<String?> opus = const Value.absent(),
    Value<String?> key = const Value.absent(),
    Value<String?> movements = const Value.absent(),
    Value<int?> lastPracticedYear = const Value.absent(),
    WorkStatus? status,
  }) => WorkRow(
    id: id ?? this.id,
    title: title ?? this.title,
    composerId: composerId ?? this.composerId,
    opus: opus.present ? opus.value : this.opus,
    key: key.present ? key.value : this.key,
    movements: movements.present ? movements.value : this.movements,
    lastPracticedYear: lastPracticedYear.present
        ? lastPracticedYear.value
        : this.lastPracticedYear,
    status: status ?? this.status,
  );
  WorkRow copyWithCompanion(WorksCompanion data) {
    return WorkRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      composerId: data.composerId.present
          ? data.composerId.value
          : this.composerId,
      opus: data.opus.present ? data.opus.value : this.opus,
      key: data.key.present ? data.key.value : this.key,
      movements: data.movements.present ? data.movements.value : this.movements,
      lastPracticedYear: data.lastPracticedYear.present
          ? data.lastPracticedYear.value
          : this.lastPracticedYear,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('composerId: $composerId, ')
          ..write('opus: $opus, ')
          ..write('key: $key, ')
          ..write('movements: $movements, ')
          ..write('lastPracticedYear: $lastPracticedYear, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    composerId,
    opus,
    key,
    movements,
    lastPracticedYear,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.composerId == this.composerId &&
          other.opus == this.opus &&
          other.key == this.key &&
          other.movements == this.movements &&
          other.lastPracticedYear == this.lastPracticedYear &&
          other.status == this.status);
}

class WorksCompanion extends UpdateCompanion<WorkRow> {
  final Value<int> id;
  final Value<String> title;
  final Value<int> composerId;
  final Value<String?> opus;
  final Value<String?> key;
  final Value<String?> movements;
  final Value<int?> lastPracticedYear;
  final Value<WorkStatus> status;
  const WorksCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.composerId = const Value.absent(),
    this.opus = const Value.absent(),
    this.key = const Value.absent(),
    this.movements = const Value.absent(),
    this.lastPracticedYear = const Value.absent(),
    this.status = const Value.absent(),
  });
  WorksCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required int composerId,
    this.opus = const Value.absent(),
    this.key = const Value.absent(),
    this.movements = const Value.absent(),
    this.lastPracticedYear = const Value.absent(),
    this.status = const Value.absent(),
  }) : title = Value(title),
       composerId = Value(composerId);
  static Insertable<WorkRow> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<int>? composerId,
    Expression<String>? opus,
    Expression<String>? key,
    Expression<String>? movements,
    Expression<int>? lastPracticedYear,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (composerId != null) 'composer_id': composerId,
      if (opus != null) 'opus': opus,
      if (key != null) 'key': key,
      if (movements != null) 'movements': movements,
      if (lastPracticedYear != null) 'last_practiced_year': lastPracticedYear,
      if (status != null) 'status': status,
    });
  }

  WorksCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<int>? composerId,
    Value<String?>? opus,
    Value<String?>? key,
    Value<String?>? movements,
    Value<int?>? lastPracticedYear,
    Value<WorkStatus>? status,
  }) {
    return WorksCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      composerId: composerId ?? this.composerId,
      opus: opus ?? this.opus,
      key: key ?? this.key,
      movements: movements ?? this.movements,
      lastPracticedYear: lastPracticedYear ?? this.lastPracticedYear,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (composerId.present) {
      map['composer_id'] = Variable<int>(composerId.value);
    }
    if (opus.present) {
      map['opus'] = Variable<String>(opus.value);
    }
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (movements.present) {
      map['movements'] = Variable<String>(movements.value);
    }
    if (lastPracticedYear.present) {
      map['last_practiced_year'] = Variable<int>(lastPracticedYear.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $WorksTable.$converterstatus.toSql(status.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorksCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('composerId: $composerId, ')
          ..write('opus: $opus, ')
          ..write('key: $key, ')
          ..write('movements: $movements, ')
          ..write('lastPracticedYear: $lastPracticedYear, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class $WorksEditionsRelationTable extends WorksEditionsRelation
    with TableInfo<$WorksEditionsRelationTable, WorksEditionsRelationData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorksEditionsRelationTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _workIdMeta = const VerificationMeta('workId');
  @override
  late final GeneratedColumn<int> workId = GeneratedColumn<int>(
    'work_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES works (id)',
    ),
  );
  static const VerificationMeta _editionIdMeta = const VerificationMeta(
    'editionId',
  );
  @override
  late final GeneratedColumn<int> editionId = GeneratedColumn<int>(
    'edition_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES editions (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [workId, editionId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'works_editions_relation';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorksEditionsRelationData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('work_id')) {
      context.handle(
        _workIdMeta,
        workId.isAcceptableOrUnknown(data['work_id']!, _workIdMeta),
      );
    } else if (isInserting) {
      context.missing(_workIdMeta);
    }
    if (data.containsKey('edition_id')) {
      context.handle(
        _editionIdMeta,
        editionId.isAcceptableOrUnknown(data['edition_id']!, _editionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_editionIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {workId, editionId};
  @override
  WorksEditionsRelationData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorksEditionsRelationData(
      workId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}work_id'],
      )!,
      editionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}edition_id'],
      )!,
    );
  }

  @override
  $WorksEditionsRelationTable createAlias(String alias) {
    return $WorksEditionsRelationTable(attachedDatabase, alias);
  }
}

class WorksEditionsRelationData extends DataClass
    implements Insertable<WorksEditionsRelationData> {
  final int workId;
  final int editionId;
  const WorksEditionsRelationData({
    required this.workId,
    required this.editionId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['work_id'] = Variable<int>(workId);
    map['edition_id'] = Variable<int>(editionId);
    return map;
  }

  WorksEditionsRelationCompanion toCompanion(bool nullToAbsent) {
    return WorksEditionsRelationCompanion(
      workId: Value(workId),
      editionId: Value(editionId),
    );
  }

  factory WorksEditionsRelationData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorksEditionsRelationData(
      workId: serializer.fromJson<int>(json['workId']),
      editionId: serializer.fromJson<int>(json['editionId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'workId': serializer.toJson<int>(workId),
      'editionId': serializer.toJson<int>(editionId),
    };
  }

  WorksEditionsRelationData copyWith({int? workId, int? editionId}) =>
      WorksEditionsRelationData(
        workId: workId ?? this.workId,
        editionId: editionId ?? this.editionId,
      );
  WorksEditionsRelationData copyWithCompanion(
    WorksEditionsRelationCompanion data,
  ) {
    return WorksEditionsRelationData(
      workId: data.workId.present ? data.workId.value : this.workId,
      editionId: data.editionId.present ? data.editionId.value : this.editionId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorksEditionsRelationData(')
          ..write('workId: $workId, ')
          ..write('editionId: $editionId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(workId, editionId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorksEditionsRelationData &&
          other.workId == this.workId &&
          other.editionId == this.editionId);
}

class WorksEditionsRelationCompanion
    extends UpdateCompanion<WorksEditionsRelationData> {
  final Value<int> workId;
  final Value<int> editionId;
  final Value<int> rowid;
  const WorksEditionsRelationCompanion({
    this.workId = const Value.absent(),
    this.editionId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorksEditionsRelationCompanion.insert({
    required int workId,
    required int editionId,
    this.rowid = const Value.absent(),
  }) : workId = Value(workId),
       editionId = Value(editionId);
  static Insertable<WorksEditionsRelationData> custom({
    Expression<int>? workId,
    Expression<int>? editionId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (workId != null) 'work_id': workId,
      if (editionId != null) 'edition_id': editionId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorksEditionsRelationCompanion copyWith({
    Value<int>? workId,
    Value<int>? editionId,
    Value<int>? rowid,
  }) {
    return WorksEditionsRelationCompanion(
      workId: workId ?? this.workId,
      editionId: editionId ?? this.editionId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (workId.present) {
      map['work_id'] = Variable<int>(workId.value);
    }
    if (editionId.present) {
      map['edition_id'] = Variable<int>(editionId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorksEditionsRelationCompanion(')
          ..write('workId: $workId, ')
          ..write('editionId: $editionId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ComposersTable composers = $ComposersTable(this);
  late final $EditionsTable editions = $EditionsTable(this);
  late final $WorksTable works = $WorksTable(this);
  late final $WorksEditionsRelationTable worksEditionsRelation =
      $WorksEditionsRelationTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    composers,
    editions,
    works,
    worksEditionsRelation,
  ];
}

typedef $$ComposersTableCreateCompanionBuilder =
    ComposersCompanion Function({
      Value<int> id,
      required String name,
      required String firstName,
      Value<int?> birthYear,
      Value<int?> deathYear,
      Value<Epoch?> epoch,
    });
typedef $$ComposersTableUpdateCompanionBuilder =
    ComposersCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> firstName,
      Value<int?> birthYear,
      Value<int?> deathYear,
      Value<Epoch?> epoch,
    });

final class $$ComposersTableReferences
    extends BaseReferences<_$AppDatabase, $ComposersTable, ComposerRow> {
  $$ComposersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$EditionsTable, List<EditionRow>>
  _editionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.editions,
    aliasName: $_aliasNameGenerator(db.composers.id, db.editions.composerId),
  );

  $$EditionsTableProcessedTableManager get editionsRefs {
    final manager = $$EditionsTableTableManager(
      $_db,
      $_db.editions,
    ).filter((f) => f.composerId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_editionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$WorksTable, List<WorkRow>> _worksRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.works,
    aliasName: $_aliasNameGenerator(db.composers.id, db.works.composerId),
  );

  $$WorksTableProcessedTableManager get worksRefs {
    final manager = $$WorksTableTableManager(
      $_db,
      $_db.works,
    ).filter((f) => f.composerId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_worksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ComposersTableFilterComposer
    extends Composer<_$AppDatabase, $ComposersTable> {
  $$ComposersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get birthYear => $composableBuilder(
    column: $table.birthYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deathYear => $composableBuilder(
    column: $table.deathYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Epoch?, Epoch, String> get epoch =>
      $composableBuilder(
        column: $table.epoch,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  Expression<bool> editionsRefs(
    Expression<bool> Function($$EditionsTableFilterComposer f) f,
  ) {
    final $$EditionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.editions,
      getReferencedColumn: (t) => t.composerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EditionsTableFilterComposer(
            $db: $db,
            $table: $db.editions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> worksRefs(
    Expression<bool> Function($$WorksTableFilterComposer f) f,
  ) {
    final $$WorksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.works,
      getReferencedColumn: (t) => t.composerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorksTableFilterComposer(
            $db: $db,
            $table: $db.works,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ComposersTableOrderingComposer
    extends Composer<_$AppDatabase, $ComposersTable> {
  $$ComposersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get birthYear => $composableBuilder(
    column: $table.birthYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deathYear => $composableBuilder(
    column: $table.deathYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get epoch => $composableBuilder(
    column: $table.epoch,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ComposersTableAnnotationComposer
    extends Composer<_$AppDatabase, $ComposersTable> {
  $$ComposersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get firstName =>
      $composableBuilder(column: $table.firstName, builder: (column) => column);

  GeneratedColumn<int> get birthYear =>
      $composableBuilder(column: $table.birthYear, builder: (column) => column);

  GeneratedColumn<int> get deathYear =>
      $composableBuilder(column: $table.deathYear, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Epoch?, String> get epoch =>
      $composableBuilder(column: $table.epoch, builder: (column) => column);

  Expression<T> editionsRefs<T extends Object>(
    Expression<T> Function($$EditionsTableAnnotationComposer a) f,
  ) {
    final $$EditionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.editions,
      getReferencedColumn: (t) => t.composerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EditionsTableAnnotationComposer(
            $db: $db,
            $table: $db.editions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> worksRefs<T extends Object>(
    Expression<T> Function($$WorksTableAnnotationComposer a) f,
  ) {
    final $$WorksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.works,
      getReferencedColumn: (t) => t.composerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorksTableAnnotationComposer(
            $db: $db,
            $table: $db.works,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ComposersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ComposersTable,
          ComposerRow,
          $$ComposersTableFilterComposer,
          $$ComposersTableOrderingComposer,
          $$ComposersTableAnnotationComposer,
          $$ComposersTableCreateCompanionBuilder,
          $$ComposersTableUpdateCompanionBuilder,
          (ComposerRow, $$ComposersTableReferences),
          ComposerRow,
          PrefetchHooks Function({bool editionsRefs, bool worksRefs})
        > {
  $$ComposersTableTableManager(_$AppDatabase db, $ComposersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ComposersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ComposersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ComposersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> firstName = const Value.absent(),
                Value<int?> birthYear = const Value.absent(),
                Value<int?> deathYear = const Value.absent(),
                Value<Epoch?> epoch = const Value.absent(),
              }) => ComposersCompanion(
                id: id,
                name: name,
                firstName: firstName,
                birthYear: birthYear,
                deathYear: deathYear,
                epoch: epoch,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String firstName,
                Value<int?> birthYear = const Value.absent(),
                Value<int?> deathYear = const Value.absent(),
                Value<Epoch?> epoch = const Value.absent(),
              }) => ComposersCompanion.insert(
                id: id,
                name: name,
                firstName: firstName,
                birthYear: birthYear,
                deathYear: deathYear,
                epoch: epoch,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ComposersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({editionsRefs = false, worksRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (editionsRefs) db.editions,
                if (worksRefs) db.works,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (editionsRefs)
                    await $_getPrefetchedData<
                      ComposerRow,
                      $ComposersTable,
                      EditionRow
                    >(
                      currentTable: table,
                      referencedTable: $$ComposersTableReferences
                          ._editionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ComposersTableReferences(
                            db,
                            table,
                            p0,
                          ).editionsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.composerId == item.id),
                      typedResults: items,
                    ),
                  if (worksRefs)
                    await $_getPrefetchedData<
                      ComposerRow,
                      $ComposersTable,
                      WorkRow
                    >(
                      currentTable: table,
                      referencedTable: $$ComposersTableReferences
                          ._worksRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ComposersTableReferences(db, table, p0).worksRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.composerId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ComposersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ComposersTable,
      ComposerRow,
      $$ComposersTableFilterComposer,
      $$ComposersTableOrderingComposer,
      $$ComposersTableAnnotationComposer,
      $$ComposersTableCreateCompanionBuilder,
      $$ComposersTableUpdateCompanionBuilder,
      (ComposerRow, $$ComposersTableReferences),
      ComposerRow,
      PrefetchHooks Function({bool editionsRefs, bool worksRefs})
    >;
typedef $$EditionsTableCreateCompanionBuilder =
    EditionsCompanion Function({
      Value<int> id,
      required String title,
      required String publisher,
      Value<String?> editor,
      Value<int?> composerId,
      Value<bool> isSammelausgabe,
      Value<bool> isUrtext,
    });
typedef $$EditionsTableUpdateCompanionBuilder =
    EditionsCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String> publisher,
      Value<String?> editor,
      Value<int?> composerId,
      Value<bool> isSammelausgabe,
      Value<bool> isUrtext,
    });

final class $$EditionsTableReferences
    extends BaseReferences<_$AppDatabase, $EditionsTable, EditionRow> {
  $$EditionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ComposersTable _composerIdTable(_$AppDatabase db) =>
      db.composers.createAlias(
        $_aliasNameGenerator(db.editions.composerId, db.composers.id),
      );

  $$ComposersTableProcessedTableManager? get composerId {
    final $_column = $_itemColumn<int>('composer_id');
    if ($_column == null) return null;
    final manager = $$ComposersTableTableManager(
      $_db,
      $_db.composers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_composerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $WorksEditionsRelationTable,
    List<WorksEditionsRelationData>
  >
  _worksEditionsRelationRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.worksEditionsRelation,
        aliasName: $_aliasNameGenerator(
          db.editions.id,
          db.worksEditionsRelation.editionId,
        ),
      );

  $$WorksEditionsRelationTableProcessedTableManager
  get worksEditionsRelationRefs {
    final manager = $$WorksEditionsRelationTableTableManager(
      $_db,
      $_db.worksEditionsRelation,
    ).filter((f) => f.editionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _worksEditionsRelationRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$EditionsTableFilterComposer
    extends Composer<_$AppDatabase, $EditionsTable> {
  $$EditionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get publisher => $composableBuilder(
    column: $table.publisher,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get editor => $composableBuilder(
    column: $table.editor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSammelausgabe => $composableBuilder(
    column: $table.isSammelausgabe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isUrtext => $composableBuilder(
    column: $table.isUrtext,
    builder: (column) => ColumnFilters(column),
  );

  $$ComposersTableFilterComposer get composerId {
    final $$ComposersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.composerId,
      referencedTable: $db.composers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComposersTableFilterComposer(
            $db: $db,
            $table: $db.composers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> worksEditionsRelationRefs(
    Expression<bool> Function($$WorksEditionsRelationTableFilterComposer f) f,
  ) {
    final $$WorksEditionsRelationTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.worksEditionsRelation,
          getReferencedColumn: (t) => t.editionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WorksEditionsRelationTableFilterComposer(
                $db: $db,
                $table: $db.worksEditionsRelation,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$EditionsTableOrderingComposer
    extends Composer<_$AppDatabase, $EditionsTable> {
  $$EditionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get publisher => $composableBuilder(
    column: $table.publisher,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get editor => $composableBuilder(
    column: $table.editor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSammelausgabe => $composableBuilder(
    column: $table.isSammelausgabe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isUrtext => $composableBuilder(
    column: $table.isUrtext,
    builder: (column) => ColumnOrderings(column),
  );

  $$ComposersTableOrderingComposer get composerId {
    final $$ComposersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.composerId,
      referencedTable: $db.composers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComposersTableOrderingComposer(
            $db: $db,
            $table: $db.composers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EditionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EditionsTable> {
  $$EditionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get publisher =>
      $composableBuilder(column: $table.publisher, builder: (column) => column);

  GeneratedColumn<String> get editor =>
      $composableBuilder(column: $table.editor, builder: (column) => column);

  GeneratedColumn<bool> get isSammelausgabe => $composableBuilder(
    column: $table.isSammelausgabe,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isUrtext =>
      $composableBuilder(column: $table.isUrtext, builder: (column) => column);

  $$ComposersTableAnnotationComposer get composerId {
    final $$ComposersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.composerId,
      referencedTable: $db.composers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComposersTableAnnotationComposer(
            $db: $db,
            $table: $db.composers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> worksEditionsRelationRefs<T extends Object>(
    Expression<T> Function($$WorksEditionsRelationTableAnnotationComposer a) f,
  ) {
    final $$WorksEditionsRelationTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.worksEditionsRelation,
          getReferencedColumn: (t) => t.editionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WorksEditionsRelationTableAnnotationComposer(
                $db: $db,
                $table: $db.worksEditionsRelation,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$EditionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EditionsTable,
          EditionRow,
          $$EditionsTableFilterComposer,
          $$EditionsTableOrderingComposer,
          $$EditionsTableAnnotationComposer,
          $$EditionsTableCreateCompanionBuilder,
          $$EditionsTableUpdateCompanionBuilder,
          (EditionRow, $$EditionsTableReferences),
          EditionRow,
          PrefetchHooks Function({
            bool composerId,
            bool worksEditionsRelationRefs,
          })
        > {
  $$EditionsTableTableManager(_$AppDatabase db, $EditionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EditionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EditionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EditionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> publisher = const Value.absent(),
                Value<String?> editor = const Value.absent(),
                Value<int?> composerId = const Value.absent(),
                Value<bool> isSammelausgabe = const Value.absent(),
                Value<bool> isUrtext = const Value.absent(),
              }) => EditionsCompanion(
                id: id,
                title: title,
                publisher: publisher,
                editor: editor,
                composerId: composerId,
                isSammelausgabe: isSammelausgabe,
                isUrtext: isUrtext,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String publisher,
                Value<String?> editor = const Value.absent(),
                Value<int?> composerId = const Value.absent(),
                Value<bool> isSammelausgabe = const Value.absent(),
                Value<bool> isUrtext = const Value.absent(),
              }) => EditionsCompanion.insert(
                id: id,
                title: title,
                publisher: publisher,
                editor: editor,
                composerId: composerId,
                isSammelausgabe: isSammelausgabe,
                isUrtext: isUrtext,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$EditionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({composerId = false, worksEditionsRelationRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (worksEditionsRelationRefs) db.worksEditionsRelation,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (composerId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.composerId,
                                    referencedTable: $$EditionsTableReferences
                                        ._composerIdTable(db),
                                    referencedColumn: $$EditionsTableReferences
                                        ._composerIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (worksEditionsRelationRefs)
                        await $_getPrefetchedData<
                          EditionRow,
                          $EditionsTable,
                          WorksEditionsRelationData
                        >(
                          currentTable: table,
                          referencedTable: $$EditionsTableReferences
                              ._worksEditionsRelationRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EditionsTableReferences(
                                db,
                                table,
                                p0,
                              ).worksEditionsRelationRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.editionId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$EditionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EditionsTable,
      EditionRow,
      $$EditionsTableFilterComposer,
      $$EditionsTableOrderingComposer,
      $$EditionsTableAnnotationComposer,
      $$EditionsTableCreateCompanionBuilder,
      $$EditionsTableUpdateCompanionBuilder,
      (EditionRow, $$EditionsTableReferences),
      EditionRow,
      PrefetchHooks Function({bool composerId, bool worksEditionsRelationRefs})
    >;
typedef $$WorksTableCreateCompanionBuilder =
    WorksCompanion Function({
      Value<int> id,
      required String title,
      required int composerId,
      Value<String?> opus,
      Value<String?> key,
      Value<String?> movements,
      Value<int?> lastPracticedYear,
      Value<WorkStatus> status,
    });
typedef $$WorksTableUpdateCompanionBuilder =
    WorksCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<int> composerId,
      Value<String?> opus,
      Value<String?> key,
      Value<String?> movements,
      Value<int?> lastPracticedYear,
      Value<WorkStatus> status,
    });

final class $$WorksTableReferences
    extends BaseReferences<_$AppDatabase, $WorksTable, WorkRow> {
  $$WorksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ComposersTable _composerIdTable(_$AppDatabase db) => db.composers
      .createAlias($_aliasNameGenerator(db.works.composerId, db.composers.id));

  $$ComposersTableProcessedTableManager get composerId {
    final $_column = $_itemColumn<int>('composer_id')!;

    final manager = $$ComposersTableTableManager(
      $_db,
      $_db.composers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_composerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $WorksEditionsRelationTable,
    List<WorksEditionsRelationData>
  >
  _worksEditionsRelationRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.worksEditionsRelation,
        aliasName: $_aliasNameGenerator(
          db.works.id,
          db.worksEditionsRelation.workId,
        ),
      );

  $$WorksEditionsRelationTableProcessedTableManager
  get worksEditionsRelationRefs {
    final manager = $$WorksEditionsRelationTableTableManager(
      $_db,
      $_db.worksEditionsRelation,
    ).filter((f) => f.workId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _worksEditionsRelationRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$WorksTableFilterComposer extends Composer<_$AppDatabase, $WorksTable> {
  $$WorksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get opus => $composableBuilder(
    column: $table.opus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get movements => $composableBuilder(
    column: $table.movements,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastPracticedYear => $composableBuilder(
    column: $table.lastPracticedYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<WorkStatus, WorkStatus, String> get status =>
      $composableBuilder(
        column: $table.status,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$ComposersTableFilterComposer get composerId {
    final $$ComposersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.composerId,
      referencedTable: $db.composers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComposersTableFilterComposer(
            $db: $db,
            $table: $db.composers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> worksEditionsRelationRefs(
    Expression<bool> Function($$WorksEditionsRelationTableFilterComposer f) f,
  ) {
    final $$WorksEditionsRelationTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.worksEditionsRelation,
          getReferencedColumn: (t) => t.workId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WorksEditionsRelationTableFilterComposer(
                $db: $db,
                $table: $db.worksEditionsRelation,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$WorksTableOrderingComposer
    extends Composer<_$AppDatabase, $WorksTable> {
  $$WorksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get opus => $composableBuilder(
    column: $table.opus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get movements => $composableBuilder(
    column: $table.movements,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastPracticedYear => $composableBuilder(
    column: $table.lastPracticedYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $$ComposersTableOrderingComposer get composerId {
    final $$ComposersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.composerId,
      referencedTable: $db.composers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComposersTableOrderingComposer(
            $db: $db,
            $table: $db.composers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorksTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorksTable> {
  $$WorksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get opus =>
      $composableBuilder(column: $table.opus, builder: (column) => column);

  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get movements =>
      $composableBuilder(column: $table.movements, builder: (column) => column);

  GeneratedColumn<int> get lastPracticedYear => $composableBuilder(
    column: $table.lastPracticedYear,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<WorkStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $$ComposersTableAnnotationComposer get composerId {
    final $$ComposersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.composerId,
      referencedTable: $db.composers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComposersTableAnnotationComposer(
            $db: $db,
            $table: $db.composers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> worksEditionsRelationRefs<T extends Object>(
    Expression<T> Function($$WorksEditionsRelationTableAnnotationComposer a) f,
  ) {
    final $$WorksEditionsRelationTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.worksEditionsRelation,
          getReferencedColumn: (t) => t.workId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WorksEditionsRelationTableAnnotationComposer(
                $db: $db,
                $table: $db.worksEditionsRelation,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$WorksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorksTable,
          WorkRow,
          $$WorksTableFilterComposer,
          $$WorksTableOrderingComposer,
          $$WorksTableAnnotationComposer,
          $$WorksTableCreateCompanionBuilder,
          $$WorksTableUpdateCompanionBuilder,
          (WorkRow, $$WorksTableReferences),
          WorkRow,
          PrefetchHooks Function({
            bool composerId,
            bool worksEditionsRelationRefs,
          })
        > {
  $$WorksTableTableManager(_$AppDatabase db, $WorksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> composerId = const Value.absent(),
                Value<String?> opus = const Value.absent(),
                Value<String?> key = const Value.absent(),
                Value<String?> movements = const Value.absent(),
                Value<int?> lastPracticedYear = const Value.absent(),
                Value<WorkStatus> status = const Value.absent(),
              }) => WorksCompanion(
                id: id,
                title: title,
                composerId: composerId,
                opus: opus,
                key: key,
                movements: movements,
                lastPracticedYear: lastPracticedYear,
                status: status,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required int composerId,
                Value<String?> opus = const Value.absent(),
                Value<String?> key = const Value.absent(),
                Value<String?> movements = const Value.absent(),
                Value<int?> lastPracticedYear = const Value.absent(),
                Value<WorkStatus> status = const Value.absent(),
              }) => WorksCompanion.insert(
                id: id,
                title: title,
                composerId: composerId,
                opus: opus,
                key: key,
                movements: movements,
                lastPracticedYear: lastPracticedYear,
                status: status,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$WorksTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({composerId = false, worksEditionsRelationRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (worksEditionsRelationRefs) db.worksEditionsRelation,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (composerId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.composerId,
                                    referencedTable: $$WorksTableReferences
                                        ._composerIdTable(db),
                                    referencedColumn: $$WorksTableReferences
                                        ._composerIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (worksEditionsRelationRefs)
                        await $_getPrefetchedData<
                          WorkRow,
                          $WorksTable,
                          WorksEditionsRelationData
                        >(
                          currentTable: table,
                          referencedTable: $$WorksTableReferences
                              ._worksEditionsRelationRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WorksTableReferences(
                                db,
                                table,
                                p0,
                              ).worksEditionsRelationRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.workId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$WorksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorksTable,
      WorkRow,
      $$WorksTableFilterComposer,
      $$WorksTableOrderingComposer,
      $$WorksTableAnnotationComposer,
      $$WorksTableCreateCompanionBuilder,
      $$WorksTableUpdateCompanionBuilder,
      (WorkRow, $$WorksTableReferences),
      WorkRow,
      PrefetchHooks Function({bool composerId, bool worksEditionsRelationRefs})
    >;
typedef $$WorksEditionsRelationTableCreateCompanionBuilder =
    WorksEditionsRelationCompanion Function({
      required int workId,
      required int editionId,
      Value<int> rowid,
    });
typedef $$WorksEditionsRelationTableUpdateCompanionBuilder =
    WorksEditionsRelationCompanion Function({
      Value<int> workId,
      Value<int> editionId,
      Value<int> rowid,
    });

final class $$WorksEditionsRelationTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $WorksEditionsRelationTable,
          WorksEditionsRelationData
        > {
  $$WorksEditionsRelationTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $WorksTable _workIdTable(_$AppDatabase db) => db.works.createAlias(
    $_aliasNameGenerator(db.worksEditionsRelation.workId, db.works.id),
  );

  $$WorksTableProcessedTableManager get workId {
    final $_column = $_itemColumn<int>('work_id')!;

    final manager = $$WorksTableTableManager(
      $_db,
      $_db.works,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $EditionsTable _editionIdTable(_$AppDatabase db) =>
      db.editions.createAlias(
        $_aliasNameGenerator(
          db.worksEditionsRelation.editionId,
          db.editions.id,
        ),
      );

  $$EditionsTableProcessedTableManager get editionId {
    final $_column = $_itemColumn<int>('edition_id')!;

    final manager = $$EditionsTableTableManager(
      $_db,
      $_db.editions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_editionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$WorksEditionsRelationTableFilterComposer
    extends Composer<_$AppDatabase, $WorksEditionsRelationTable> {
  $$WorksEditionsRelationTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$WorksTableFilterComposer get workId {
    final $$WorksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workId,
      referencedTable: $db.works,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorksTableFilterComposer(
            $db: $db,
            $table: $db.works,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EditionsTableFilterComposer get editionId {
    final $$EditionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.editionId,
      referencedTable: $db.editions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EditionsTableFilterComposer(
            $db: $db,
            $table: $db.editions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorksEditionsRelationTableOrderingComposer
    extends Composer<_$AppDatabase, $WorksEditionsRelationTable> {
  $$WorksEditionsRelationTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$WorksTableOrderingComposer get workId {
    final $$WorksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workId,
      referencedTable: $db.works,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorksTableOrderingComposer(
            $db: $db,
            $table: $db.works,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EditionsTableOrderingComposer get editionId {
    final $$EditionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.editionId,
      referencedTable: $db.editions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EditionsTableOrderingComposer(
            $db: $db,
            $table: $db.editions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorksEditionsRelationTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorksEditionsRelationTable> {
  $$WorksEditionsRelationTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$WorksTableAnnotationComposer get workId {
    final $$WorksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workId,
      referencedTable: $db.works,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorksTableAnnotationComposer(
            $db: $db,
            $table: $db.works,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EditionsTableAnnotationComposer get editionId {
    final $$EditionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.editionId,
      referencedTable: $db.editions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EditionsTableAnnotationComposer(
            $db: $db,
            $table: $db.editions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorksEditionsRelationTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorksEditionsRelationTable,
          WorksEditionsRelationData,
          $$WorksEditionsRelationTableFilterComposer,
          $$WorksEditionsRelationTableOrderingComposer,
          $$WorksEditionsRelationTableAnnotationComposer,
          $$WorksEditionsRelationTableCreateCompanionBuilder,
          $$WorksEditionsRelationTableUpdateCompanionBuilder,
          (WorksEditionsRelationData, $$WorksEditionsRelationTableReferences),
          WorksEditionsRelationData,
          PrefetchHooks Function({bool workId, bool editionId})
        > {
  $$WorksEditionsRelationTableTableManager(
    _$AppDatabase db,
    $WorksEditionsRelationTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorksEditionsRelationTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$WorksEditionsRelationTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$WorksEditionsRelationTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> workId = const Value.absent(),
                Value<int> editionId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorksEditionsRelationCompanion(
                workId: workId,
                editionId: editionId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int workId,
                required int editionId,
                Value<int> rowid = const Value.absent(),
              }) => WorksEditionsRelationCompanion.insert(
                workId: workId,
                editionId: editionId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$WorksEditionsRelationTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({workId = false, editionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (workId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.workId,
                                referencedTable:
                                    $$WorksEditionsRelationTableReferences
                                        ._workIdTable(db),
                                referencedColumn:
                                    $$WorksEditionsRelationTableReferences
                                        ._workIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (editionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.editionId,
                                referencedTable:
                                    $$WorksEditionsRelationTableReferences
                                        ._editionIdTable(db),
                                referencedColumn:
                                    $$WorksEditionsRelationTableReferences
                                        ._editionIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$WorksEditionsRelationTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorksEditionsRelationTable,
      WorksEditionsRelationData,
      $$WorksEditionsRelationTableFilterComposer,
      $$WorksEditionsRelationTableOrderingComposer,
      $$WorksEditionsRelationTableAnnotationComposer,
      $$WorksEditionsRelationTableCreateCompanionBuilder,
      $$WorksEditionsRelationTableUpdateCompanionBuilder,
      (WorksEditionsRelationData, $$WorksEditionsRelationTableReferences),
      WorksEditionsRelationData,
      PrefetchHooks Function({bool workId, bool editionId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ComposersTableTableManager get composers =>
      $$ComposersTableTableManager(_db, _db.composers);
  $$EditionsTableTableManager get editions =>
      $$EditionsTableTableManager(_db, _db.editions);
  $$WorksTableTableManager get works =>
      $$WorksTableTableManager(_db, _db.works);
  $$WorksEditionsRelationTableTableManager get worksEditionsRelation =>
      $$WorksEditionsRelationTableTableManager(_db, _db.worksEditionsRelation);
}
