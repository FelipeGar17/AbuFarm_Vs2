// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FlocksTable extends Flocks with TableInfo<$FlocksTable, Flock> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FlocksTable(this.attachedDatabase, [this._alias]);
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
  @override
  late final GeneratedColumnWithTypeConverter<FlockPurpose, String> purpose =
      GeneratedColumn<String>(
        'purpose',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<FlockPurpose>($FlocksTable.$converterpurpose);
  static const VerificationMeta _speciesMeta = const VerificationMeta(
    'species',
  );
  @override
  late final GeneratedColumn<String> species = GeneratedColumn<String>(
    'species',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _breedMeta = const VerificationMeta('breed');
  @override
  late final GeneratedColumn<String> breed = GeneratedColumn<String>(
    'breed',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _acquisitionDateMeta = const VerificationMeta(
    'acquisitionDate',
  );
  @override
  late final GeneratedColumn<DateTime> acquisitionDate =
      GeneratedColumn<DateTime>(
        'acquisition_date',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _initialAgeInDaysMeta = const VerificationMeta(
    'initialAgeInDays',
  );
  @override
  late final GeneratedColumn<int> initialAgeInDays = GeneratedColumn<int>(
    'initial_age_in_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _initialQuantityMeta = const VerificationMeta(
    'initialQuantity',
  );
  @override
  late final GeneratedColumn<int> initialQuantity = GeneratedColumn<int>(
    'initial_quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currentQuantityMeta = const VerificationMeta(
    'currentQuantity',
  );
  @override
  late final GeneratedColumn<int> currentQuantity = GeneratedColumn<int>(
    'current_quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mortalityCountMeta = const VerificationMeta(
    'mortalityCount',
  );
  @override
  late final GeneratedColumn<int> mortalityCount = GeneratedColumn<int>(
    'mortality_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _purchasePriceMeta = const VerificationMeta(
    'purchasePrice',
  );
  @override
  late final GeneratedColumn<double> purchasePrice = GeneratedColumn<double>(
    'purchase_price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<FlockStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('activo'),
      ).withConverter<FlockStatus>($FlocksTable.$converterstatus);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    purpose,
    species,
    breed,
    acquisitionDate,
    initialAgeInDays,
    initialQuantity,
    currentQuantity,
    mortalityCount,
    source,
    purchasePrice,
    description,
    notes,
    status,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'flocks';
  @override
  VerificationContext validateIntegrity(
    Insertable<Flock> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('species')) {
      context.handle(
        _speciesMeta,
        species.isAcceptableOrUnknown(data['species']!, _speciesMeta),
      );
    } else if (isInserting) {
      context.missing(_speciesMeta);
    }
    if (data.containsKey('breed')) {
      context.handle(
        _breedMeta,
        breed.isAcceptableOrUnknown(data['breed']!, _breedMeta),
      );
    } else if (isInserting) {
      context.missing(_breedMeta);
    }
    if (data.containsKey('acquisition_date')) {
      context.handle(
        _acquisitionDateMeta,
        acquisitionDate.isAcceptableOrUnknown(
          data['acquisition_date']!,
          _acquisitionDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_acquisitionDateMeta);
    }
    if (data.containsKey('initial_age_in_days')) {
      context.handle(
        _initialAgeInDaysMeta,
        initialAgeInDays.isAcceptableOrUnknown(
          data['initial_age_in_days']!,
          _initialAgeInDaysMeta,
        ),
      );
    }
    if (data.containsKey('initial_quantity')) {
      context.handle(
        _initialQuantityMeta,
        initialQuantity.isAcceptableOrUnknown(
          data['initial_quantity']!,
          _initialQuantityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_initialQuantityMeta);
    }
    if (data.containsKey('current_quantity')) {
      context.handle(
        _currentQuantityMeta,
        currentQuantity.isAcceptableOrUnknown(
          data['current_quantity']!,
          _currentQuantityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currentQuantityMeta);
    }
    if (data.containsKey('mortality_count')) {
      context.handle(
        _mortalityCountMeta,
        mortalityCount.isAcceptableOrUnknown(
          data['mortality_count']!,
          _mortalityCountMeta,
        ),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('purchase_price')) {
      context.handle(
        _purchasePriceMeta,
        purchasePrice.isAcceptableOrUnknown(
          data['purchase_price']!,
          _purchasePriceMeta,
        ),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Flock map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Flock(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      purpose: $FlocksTable.$converterpurpose.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}purpose'],
        )!,
      ),
      species:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}species'],
          )!,
      breed:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}breed'],
          )!,
      acquisitionDate:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}acquisition_date'],
          )!,
      initialAgeInDays:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}initial_age_in_days'],
          )!,
      initialQuantity:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}initial_quantity'],
          )!,
      currentQuantity:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}current_quantity'],
          )!,
      mortalityCount:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}mortality_count'],
          )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
      purchasePrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}purchase_price'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      status: $FlocksTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}created_at'],
          )!,
    );
  }

  @override
  $FlocksTable createAlias(String alias) {
    return $FlocksTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<FlockPurpose, String, String> $converterpurpose =
      const EnumNameConverter<FlockPurpose>(FlockPurpose.values);
  static JsonTypeConverter2<FlockStatus, String, String> $converterstatus =
      const EnumNameConverter<FlockStatus>(FlockStatus.values);
}

class Flock extends DataClass implements Insertable<Flock> {
  final int id;
  final FlockPurpose purpose;
  final String species;
  final String breed;
  final DateTime acquisitionDate;
  final int initialAgeInDays;
  final int initialQuantity;
  final int currentQuantity;
  final int mortalityCount;
  final String? source;
  final double? purchasePrice;
  final String? description;
  final String? notes;
  final FlockStatus status;
  final DateTime createdAt;
  const Flock({
    required this.id,
    required this.purpose,
    required this.species,
    required this.breed,
    required this.acquisitionDate,
    required this.initialAgeInDays,
    required this.initialQuantity,
    required this.currentQuantity,
    required this.mortalityCount,
    this.source,
    this.purchasePrice,
    this.description,
    this.notes,
    required this.status,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    {
      map['purpose'] = Variable<String>(
        $FlocksTable.$converterpurpose.toSql(purpose),
      );
    }
    map['species'] = Variable<String>(species);
    map['breed'] = Variable<String>(breed);
    map['acquisition_date'] = Variable<DateTime>(acquisitionDate);
    map['initial_age_in_days'] = Variable<int>(initialAgeInDays);
    map['initial_quantity'] = Variable<int>(initialQuantity);
    map['current_quantity'] = Variable<int>(currentQuantity);
    map['mortality_count'] = Variable<int>(mortalityCount);
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    if (!nullToAbsent || purchasePrice != null) {
      map['purchase_price'] = Variable<double>(purchasePrice);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    {
      map['status'] = Variable<String>(
        $FlocksTable.$converterstatus.toSql(status),
      );
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FlocksCompanion toCompanion(bool nullToAbsent) {
    return FlocksCompanion(
      id: Value(id),
      purpose: Value(purpose),
      species: Value(species),
      breed: Value(breed),
      acquisitionDate: Value(acquisitionDate),
      initialAgeInDays: Value(initialAgeInDays),
      initialQuantity: Value(initialQuantity),
      currentQuantity: Value(currentQuantity),
      mortalityCount: Value(mortalityCount),
      source:
          source == null && nullToAbsent ? const Value.absent() : Value(source),
      purchasePrice:
          purchasePrice == null && nullToAbsent
              ? const Value.absent()
              : Value(purchasePrice),
      description:
          description == null && nullToAbsent
              ? const Value.absent()
              : Value(description),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      status: Value(status),
      createdAt: Value(createdAt),
    );
  }

  factory Flock.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Flock(
      id: serializer.fromJson<int>(json['id']),
      purpose: $FlocksTable.$converterpurpose.fromJson(
        serializer.fromJson<String>(json['purpose']),
      ),
      species: serializer.fromJson<String>(json['species']),
      breed: serializer.fromJson<String>(json['breed']),
      acquisitionDate: serializer.fromJson<DateTime>(json['acquisitionDate']),
      initialAgeInDays: serializer.fromJson<int>(json['initialAgeInDays']),
      initialQuantity: serializer.fromJson<int>(json['initialQuantity']),
      currentQuantity: serializer.fromJson<int>(json['currentQuantity']),
      mortalityCount: serializer.fromJson<int>(json['mortalityCount']),
      source: serializer.fromJson<String?>(json['source']),
      purchasePrice: serializer.fromJson<double?>(json['purchasePrice']),
      description: serializer.fromJson<String?>(json['description']),
      notes: serializer.fromJson<String?>(json['notes']),
      status: $FlocksTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'purpose': serializer.toJson<String>(
        $FlocksTable.$converterpurpose.toJson(purpose),
      ),
      'species': serializer.toJson<String>(species),
      'breed': serializer.toJson<String>(breed),
      'acquisitionDate': serializer.toJson<DateTime>(acquisitionDate),
      'initialAgeInDays': serializer.toJson<int>(initialAgeInDays),
      'initialQuantity': serializer.toJson<int>(initialQuantity),
      'currentQuantity': serializer.toJson<int>(currentQuantity),
      'mortalityCount': serializer.toJson<int>(mortalityCount),
      'source': serializer.toJson<String?>(source),
      'purchasePrice': serializer.toJson<double?>(purchasePrice),
      'description': serializer.toJson<String?>(description),
      'notes': serializer.toJson<String?>(notes),
      'status': serializer.toJson<String>(
        $FlocksTable.$converterstatus.toJson(status),
      ),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Flock copyWith({
    int? id,
    FlockPurpose? purpose,
    String? species,
    String? breed,
    DateTime? acquisitionDate,
    int? initialAgeInDays,
    int? initialQuantity,
    int? currentQuantity,
    int? mortalityCount,
    Value<String?> source = const Value.absent(),
    Value<double?> purchasePrice = const Value.absent(),
    Value<String?> description = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    FlockStatus? status,
    DateTime? createdAt,
  }) => Flock(
    id: id ?? this.id,
    purpose: purpose ?? this.purpose,
    species: species ?? this.species,
    breed: breed ?? this.breed,
    acquisitionDate: acquisitionDate ?? this.acquisitionDate,
    initialAgeInDays: initialAgeInDays ?? this.initialAgeInDays,
    initialQuantity: initialQuantity ?? this.initialQuantity,
    currentQuantity: currentQuantity ?? this.currentQuantity,
    mortalityCount: mortalityCount ?? this.mortalityCount,
    source: source.present ? source.value : this.source,
    purchasePrice:
        purchasePrice.present ? purchasePrice.value : this.purchasePrice,
    description: description.present ? description.value : this.description,
    notes: notes.present ? notes.value : this.notes,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
  );
  Flock copyWithCompanion(FlocksCompanion data) {
    return Flock(
      id: data.id.present ? data.id.value : this.id,
      purpose: data.purpose.present ? data.purpose.value : this.purpose,
      species: data.species.present ? data.species.value : this.species,
      breed: data.breed.present ? data.breed.value : this.breed,
      acquisitionDate:
          data.acquisitionDate.present
              ? data.acquisitionDate.value
              : this.acquisitionDate,
      initialAgeInDays:
          data.initialAgeInDays.present
              ? data.initialAgeInDays.value
              : this.initialAgeInDays,
      initialQuantity:
          data.initialQuantity.present
              ? data.initialQuantity.value
              : this.initialQuantity,
      currentQuantity:
          data.currentQuantity.present
              ? data.currentQuantity.value
              : this.currentQuantity,
      mortalityCount:
          data.mortalityCount.present
              ? data.mortalityCount.value
              : this.mortalityCount,
      source: data.source.present ? data.source.value : this.source,
      purchasePrice:
          data.purchasePrice.present
              ? data.purchasePrice.value
              : this.purchasePrice,
      description:
          data.description.present ? data.description.value : this.description,
      notes: data.notes.present ? data.notes.value : this.notes,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Flock(')
          ..write('id: $id, ')
          ..write('purpose: $purpose, ')
          ..write('species: $species, ')
          ..write('breed: $breed, ')
          ..write('acquisitionDate: $acquisitionDate, ')
          ..write('initialAgeInDays: $initialAgeInDays, ')
          ..write('initialQuantity: $initialQuantity, ')
          ..write('currentQuantity: $currentQuantity, ')
          ..write('mortalityCount: $mortalityCount, ')
          ..write('source: $source, ')
          ..write('purchasePrice: $purchasePrice, ')
          ..write('description: $description, ')
          ..write('notes: $notes, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    purpose,
    species,
    breed,
    acquisitionDate,
    initialAgeInDays,
    initialQuantity,
    currentQuantity,
    mortalityCount,
    source,
    purchasePrice,
    description,
    notes,
    status,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Flock &&
          other.id == this.id &&
          other.purpose == this.purpose &&
          other.species == this.species &&
          other.breed == this.breed &&
          other.acquisitionDate == this.acquisitionDate &&
          other.initialAgeInDays == this.initialAgeInDays &&
          other.initialQuantity == this.initialQuantity &&
          other.currentQuantity == this.currentQuantity &&
          other.mortalityCount == this.mortalityCount &&
          other.source == this.source &&
          other.purchasePrice == this.purchasePrice &&
          other.description == this.description &&
          other.notes == this.notes &&
          other.status == this.status &&
          other.createdAt == this.createdAt);
}

class FlocksCompanion extends UpdateCompanion<Flock> {
  final Value<int> id;
  final Value<FlockPurpose> purpose;
  final Value<String> species;
  final Value<String> breed;
  final Value<DateTime> acquisitionDate;
  final Value<int> initialAgeInDays;
  final Value<int> initialQuantity;
  final Value<int> currentQuantity;
  final Value<int> mortalityCount;
  final Value<String?> source;
  final Value<double?> purchasePrice;
  final Value<String?> description;
  final Value<String?> notes;
  final Value<FlockStatus> status;
  final Value<DateTime> createdAt;
  const FlocksCompanion({
    this.id = const Value.absent(),
    this.purpose = const Value.absent(),
    this.species = const Value.absent(),
    this.breed = const Value.absent(),
    this.acquisitionDate = const Value.absent(),
    this.initialAgeInDays = const Value.absent(),
    this.initialQuantity = const Value.absent(),
    this.currentQuantity = const Value.absent(),
    this.mortalityCount = const Value.absent(),
    this.source = const Value.absent(),
    this.purchasePrice = const Value.absent(),
    this.description = const Value.absent(),
    this.notes = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  FlocksCompanion.insert({
    this.id = const Value.absent(),
    required FlockPurpose purpose,
    required String species,
    required String breed,
    required DateTime acquisitionDate,
    this.initialAgeInDays = const Value.absent(),
    required int initialQuantity,
    required int currentQuantity,
    this.mortalityCount = const Value.absent(),
    this.source = const Value.absent(),
    this.purchasePrice = const Value.absent(),
    this.description = const Value.absent(),
    this.notes = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : purpose = Value(purpose),
       species = Value(species),
       breed = Value(breed),
       acquisitionDate = Value(acquisitionDate),
       initialQuantity = Value(initialQuantity),
       currentQuantity = Value(currentQuantity);
  static Insertable<Flock> custom({
    Expression<int>? id,
    Expression<String>? purpose,
    Expression<String>? species,
    Expression<String>? breed,
    Expression<DateTime>? acquisitionDate,
    Expression<int>? initialAgeInDays,
    Expression<int>? initialQuantity,
    Expression<int>? currentQuantity,
    Expression<int>? mortalityCount,
    Expression<String>? source,
    Expression<double>? purchasePrice,
    Expression<String>? description,
    Expression<String>? notes,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (purpose != null) 'purpose': purpose,
      if (species != null) 'species': species,
      if (breed != null) 'breed': breed,
      if (acquisitionDate != null) 'acquisition_date': acquisitionDate,
      if (initialAgeInDays != null) 'initial_age_in_days': initialAgeInDays,
      if (initialQuantity != null) 'initial_quantity': initialQuantity,
      if (currentQuantity != null) 'current_quantity': currentQuantity,
      if (mortalityCount != null) 'mortality_count': mortalityCount,
      if (source != null) 'source': source,
      if (purchasePrice != null) 'purchase_price': purchasePrice,
      if (description != null) 'description': description,
      if (notes != null) 'notes': notes,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  FlocksCompanion copyWith({
    Value<int>? id,
    Value<FlockPurpose>? purpose,
    Value<String>? species,
    Value<String>? breed,
    Value<DateTime>? acquisitionDate,
    Value<int>? initialAgeInDays,
    Value<int>? initialQuantity,
    Value<int>? currentQuantity,
    Value<int>? mortalityCount,
    Value<String?>? source,
    Value<double?>? purchasePrice,
    Value<String?>? description,
    Value<String?>? notes,
    Value<FlockStatus>? status,
    Value<DateTime>? createdAt,
  }) {
    return FlocksCompanion(
      id: id ?? this.id,
      purpose: purpose ?? this.purpose,
      species: species ?? this.species,
      breed: breed ?? this.breed,
      acquisitionDate: acquisitionDate ?? this.acquisitionDate,
      initialAgeInDays: initialAgeInDays ?? this.initialAgeInDays,
      initialQuantity: initialQuantity ?? this.initialQuantity,
      currentQuantity: currentQuantity ?? this.currentQuantity,
      mortalityCount: mortalityCount ?? this.mortalityCount,
      source: source ?? this.source,
      purchasePrice: purchasePrice ?? this.purchasePrice,
      description: description ?? this.description,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (purpose.present) {
      map['purpose'] = Variable<String>(
        $FlocksTable.$converterpurpose.toSql(purpose.value),
      );
    }
    if (species.present) {
      map['species'] = Variable<String>(species.value);
    }
    if (breed.present) {
      map['breed'] = Variable<String>(breed.value);
    }
    if (acquisitionDate.present) {
      map['acquisition_date'] = Variable<DateTime>(acquisitionDate.value);
    }
    if (initialAgeInDays.present) {
      map['initial_age_in_days'] = Variable<int>(initialAgeInDays.value);
    }
    if (initialQuantity.present) {
      map['initial_quantity'] = Variable<int>(initialQuantity.value);
    }
    if (currentQuantity.present) {
      map['current_quantity'] = Variable<int>(currentQuantity.value);
    }
    if (mortalityCount.present) {
      map['mortality_count'] = Variable<int>(mortalityCount.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (purchasePrice.present) {
      map['purchase_price'] = Variable<double>(purchasePrice.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $FlocksTable.$converterstatus.toSql(status.value),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FlocksCompanion(')
          ..write('id: $id, ')
          ..write('purpose: $purpose, ')
          ..write('species: $species, ')
          ..write('breed: $breed, ')
          ..write('acquisitionDate: $acquisitionDate, ')
          ..write('initialAgeInDays: $initialAgeInDays, ')
          ..write('initialQuantity: $initialQuantity, ')
          ..write('currentQuantity: $currentQuantity, ')
          ..write('mortalityCount: $mortalityCount, ')
          ..write('source: $source, ')
          ..write('purchasePrice: $purchasePrice, ')
          ..write('description: $description, ')
          ..write('notes: $notes, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $FlockCompositionsTable extends FlockCompositions
    with TableInfo<$FlockCompositionsTable, FlockComposition> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FlockCompositionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _flockIdMeta = const VerificationMeta(
    'flockId',
  );
  @override
  late final GeneratedColumn<int> flockId = GeneratedColumn<int>(
    'flock_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES flocks (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<FlockCategory, String> category =
      GeneratedColumn<String>(
        'category',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<FlockCategory>(
        $FlockCompositionsTable.$convertercategory,
      );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    flockId,
    date,
    category,
    quantity,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'flock_compositions';
  @override
  VerificationContext validateIntegrity(
    Insertable<FlockComposition> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('flock_id')) {
      context.handle(
        _flockIdMeta,
        flockId.isAcceptableOrUnknown(data['flock_id']!, _flockIdMeta),
      );
    } else if (isInserting) {
      context.missing(_flockIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FlockComposition map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FlockComposition(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      flockId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}flock_id'],
          )!,
      date:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}date'],
          )!,
      category: $FlockCompositionsTable.$convertercategory.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}category'],
        )!,
      ),
      quantity:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}quantity'],
          )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}created_at'],
          )!,
    );
  }

  @override
  $FlockCompositionsTable createAlias(String alias) {
    return $FlockCompositionsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<FlockCategory, String, String> $convertercategory =
      const EnumNameConverter<FlockCategory>(FlockCategory.values);
}

class FlockComposition extends DataClass
    implements Insertable<FlockComposition> {
  final int id;
  final int flockId;
  final DateTime date;
  final FlockCategory category;
  final int quantity;
  final String? notes;
  final DateTime createdAt;
  const FlockComposition({
    required this.id,
    required this.flockId,
    required this.date,
    required this.category,
    required this.quantity,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['flock_id'] = Variable<int>(flockId);
    map['date'] = Variable<DateTime>(date);
    {
      map['category'] = Variable<String>(
        $FlockCompositionsTable.$convertercategory.toSql(category),
      );
    }
    map['quantity'] = Variable<int>(quantity);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FlockCompositionsCompanion toCompanion(bool nullToAbsent) {
    return FlockCompositionsCompanion(
      id: Value(id),
      flockId: Value(flockId),
      date: Value(date),
      category: Value(category),
      quantity: Value(quantity),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory FlockComposition.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FlockComposition(
      id: serializer.fromJson<int>(json['id']),
      flockId: serializer.fromJson<int>(json['flockId']),
      date: serializer.fromJson<DateTime>(json['date']),
      category: $FlockCompositionsTable.$convertercategory.fromJson(
        serializer.fromJson<String>(json['category']),
      ),
      quantity: serializer.fromJson<int>(json['quantity']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'flockId': serializer.toJson<int>(flockId),
      'date': serializer.toJson<DateTime>(date),
      'category': serializer.toJson<String>(
        $FlockCompositionsTable.$convertercategory.toJson(category),
      ),
      'quantity': serializer.toJson<int>(quantity),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FlockComposition copyWith({
    int? id,
    int? flockId,
    DateTime? date,
    FlockCategory? category,
    int? quantity,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => FlockComposition(
    id: id ?? this.id,
    flockId: flockId ?? this.flockId,
    date: date ?? this.date,
    category: category ?? this.category,
    quantity: quantity ?? this.quantity,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  FlockComposition copyWithCompanion(FlockCompositionsCompanion data) {
    return FlockComposition(
      id: data.id.present ? data.id.value : this.id,
      flockId: data.flockId.present ? data.flockId.value : this.flockId,
      date: data.date.present ? data.date.value : this.date,
      category: data.category.present ? data.category.value : this.category,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FlockComposition(')
          ..write('id: $id, ')
          ..write('flockId: $flockId, ')
          ..write('date: $date, ')
          ..write('category: $category, ')
          ..write('quantity: $quantity, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, flockId, date, category, quantity, notes, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FlockComposition &&
          other.id == this.id &&
          other.flockId == this.flockId &&
          other.date == this.date &&
          other.category == this.category &&
          other.quantity == this.quantity &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class FlockCompositionsCompanion extends UpdateCompanion<FlockComposition> {
  final Value<int> id;
  final Value<int> flockId;
  final Value<DateTime> date;
  final Value<FlockCategory> category;
  final Value<int> quantity;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  const FlockCompositionsCompanion({
    this.id = const Value.absent(),
    this.flockId = const Value.absent(),
    this.date = const Value.absent(),
    this.category = const Value.absent(),
    this.quantity = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  FlockCompositionsCompanion.insert({
    this.id = const Value.absent(),
    required int flockId,
    required DateTime date,
    required FlockCategory category,
    required int quantity,
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : flockId = Value(flockId),
       date = Value(date),
       category = Value(category),
       quantity = Value(quantity);
  static Insertable<FlockComposition> custom({
    Expression<int>? id,
    Expression<int>? flockId,
    Expression<DateTime>? date,
    Expression<String>? category,
    Expression<int>? quantity,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (flockId != null) 'flock_id': flockId,
      if (date != null) 'date': date,
      if (category != null) 'category': category,
      if (quantity != null) 'quantity': quantity,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  FlockCompositionsCompanion copyWith({
    Value<int>? id,
    Value<int>? flockId,
    Value<DateTime>? date,
    Value<FlockCategory>? category,
    Value<int>? quantity,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
  }) {
    return FlockCompositionsCompanion(
      id: id ?? this.id,
      flockId: flockId ?? this.flockId,
      date: date ?? this.date,
      category: category ?? this.category,
      quantity: quantity ?? this.quantity,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (flockId.present) {
      map['flock_id'] = Variable<int>(flockId.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(
        $FlockCompositionsTable.$convertercategory.toSql(category.value),
      );
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FlockCompositionsCompanion(')
          ..write('id: $id, ')
          ..write('flockId: $flockId, ')
          ..write('date: $date, ')
          ..write('category: $category, ')
          ..write('quantity: $quantity, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $FlockEventsTable extends FlockEvents
    with TableInfo<$FlockEventsTable, FlockEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FlockEventsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _flockIdMeta = const VerificationMeta(
    'flockId',
  );
  @override
  late final GeneratedColumn<int> flockId = GeneratedColumn<int>(
    'flock_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES flocks (id) ON DELETE CASCADE',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<FlockEventType, String>
  eventType = GeneratedColumn<String>(
    'event_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<FlockEventType>($FlockEventsTable.$convertereventType);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityAffectedMeta = const VerificationMeta(
    'quantityAffected',
  );
  @override
  late final GeneratedColumn<int> quantityAffected = GeneratedColumn<int>(
    'quantity_affected',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    flockId,
    eventType,
    date,
    quantityAffected,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'flock_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<FlockEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('flock_id')) {
      context.handle(
        _flockIdMeta,
        flockId.isAcceptableOrUnknown(data['flock_id']!, _flockIdMeta),
      );
    } else if (isInserting) {
      context.missing(_flockIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('quantity_affected')) {
      context.handle(
        _quantityAffectedMeta,
        quantityAffected.isAcceptableOrUnknown(
          data['quantity_affected']!,
          _quantityAffectedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_quantityAffectedMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FlockEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FlockEvent(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      flockId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}flock_id'],
          )!,
      eventType: $FlockEventsTable.$convertereventType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}event_type'],
        )!,
      ),
      date:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}date'],
          )!,
      quantityAffected:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}quantity_affected'],
          )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}created_at'],
          )!,
    );
  }

  @override
  $FlockEventsTable createAlias(String alias) {
    return $FlockEventsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<FlockEventType, String, String>
  $convertereventType = const EnumNameConverter<FlockEventType>(
    FlockEventType.values,
  );
}

class FlockEvent extends DataClass implements Insertable<FlockEvent> {
  final int id;
  final int flockId;
  final FlockEventType eventType;
  final DateTime date;
  final int quantityAffected;
  final String? notes;
  final DateTime createdAt;
  const FlockEvent({
    required this.id,
    required this.flockId,
    required this.eventType,
    required this.date,
    required this.quantityAffected,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['flock_id'] = Variable<int>(flockId);
    {
      map['event_type'] = Variable<String>(
        $FlockEventsTable.$convertereventType.toSql(eventType),
      );
    }
    map['date'] = Variable<DateTime>(date);
    map['quantity_affected'] = Variable<int>(quantityAffected);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FlockEventsCompanion toCompanion(bool nullToAbsent) {
    return FlockEventsCompanion(
      id: Value(id),
      flockId: Value(flockId),
      eventType: Value(eventType),
      date: Value(date),
      quantityAffected: Value(quantityAffected),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory FlockEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FlockEvent(
      id: serializer.fromJson<int>(json['id']),
      flockId: serializer.fromJson<int>(json['flockId']),
      eventType: $FlockEventsTable.$convertereventType.fromJson(
        serializer.fromJson<String>(json['eventType']),
      ),
      date: serializer.fromJson<DateTime>(json['date']),
      quantityAffected: serializer.fromJson<int>(json['quantityAffected']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'flockId': serializer.toJson<int>(flockId),
      'eventType': serializer.toJson<String>(
        $FlockEventsTable.$convertereventType.toJson(eventType),
      ),
      'date': serializer.toJson<DateTime>(date),
      'quantityAffected': serializer.toJson<int>(quantityAffected),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FlockEvent copyWith({
    int? id,
    int? flockId,
    FlockEventType? eventType,
    DateTime? date,
    int? quantityAffected,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => FlockEvent(
    id: id ?? this.id,
    flockId: flockId ?? this.flockId,
    eventType: eventType ?? this.eventType,
    date: date ?? this.date,
    quantityAffected: quantityAffected ?? this.quantityAffected,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  FlockEvent copyWithCompanion(FlockEventsCompanion data) {
    return FlockEvent(
      id: data.id.present ? data.id.value : this.id,
      flockId: data.flockId.present ? data.flockId.value : this.flockId,
      eventType: data.eventType.present ? data.eventType.value : this.eventType,
      date: data.date.present ? data.date.value : this.date,
      quantityAffected:
          data.quantityAffected.present
              ? data.quantityAffected.value
              : this.quantityAffected,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FlockEvent(')
          ..write('id: $id, ')
          ..write('flockId: $flockId, ')
          ..write('eventType: $eventType, ')
          ..write('date: $date, ')
          ..write('quantityAffected: $quantityAffected, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    flockId,
    eventType,
    date,
    quantityAffected,
    notes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FlockEvent &&
          other.id == this.id &&
          other.flockId == this.flockId &&
          other.eventType == this.eventType &&
          other.date == this.date &&
          other.quantityAffected == this.quantityAffected &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class FlockEventsCompanion extends UpdateCompanion<FlockEvent> {
  final Value<int> id;
  final Value<int> flockId;
  final Value<FlockEventType> eventType;
  final Value<DateTime> date;
  final Value<int> quantityAffected;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  const FlockEventsCompanion({
    this.id = const Value.absent(),
    this.flockId = const Value.absent(),
    this.eventType = const Value.absent(),
    this.date = const Value.absent(),
    this.quantityAffected = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  FlockEventsCompanion.insert({
    this.id = const Value.absent(),
    required int flockId,
    required FlockEventType eventType,
    required DateTime date,
    required int quantityAffected,
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : flockId = Value(flockId),
       eventType = Value(eventType),
       date = Value(date),
       quantityAffected = Value(quantityAffected);
  static Insertable<FlockEvent> custom({
    Expression<int>? id,
    Expression<int>? flockId,
    Expression<String>? eventType,
    Expression<DateTime>? date,
    Expression<int>? quantityAffected,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (flockId != null) 'flock_id': flockId,
      if (eventType != null) 'event_type': eventType,
      if (date != null) 'date': date,
      if (quantityAffected != null) 'quantity_affected': quantityAffected,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  FlockEventsCompanion copyWith({
    Value<int>? id,
    Value<int>? flockId,
    Value<FlockEventType>? eventType,
    Value<DateTime>? date,
    Value<int>? quantityAffected,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
  }) {
    return FlockEventsCompanion(
      id: id ?? this.id,
      flockId: flockId ?? this.flockId,
      eventType: eventType ?? this.eventType,
      date: date ?? this.date,
      quantityAffected: quantityAffected ?? this.quantityAffected,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (flockId.present) {
      map['flock_id'] = Variable<int>(flockId.value);
    }
    if (eventType.present) {
      map['event_type'] = Variable<String>(
        $FlockEventsTable.$convertereventType.toSql(eventType.value),
      );
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (quantityAffected.present) {
      map['quantity_affected'] = Variable<int>(quantityAffected.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FlockEventsCompanion(')
          ..write('id: $id, ')
          ..write('flockId: $flockId, ')
          ..write('eventType: $eventType, ')
          ..write('date: $date, ')
          ..write('quantityAffected: $quantityAffected, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $EggRecordsTable extends EggRecords
    with TableInfo<$EggRecordsTable, EggRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EggRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _datetimeMeta = const VerificationMeta(
    'datetime',
  );
  @override
  late final GeneratedColumn<DateTime> datetime = GeneratedColumn<DateTime>(
    'datetime',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    datetime,
    quantity,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'egg_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<EggRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('datetime')) {
      context.handle(
        _datetimeMeta,
        datetime.isAcceptableOrUnknown(data['datetime']!, _datetimeMeta),
      );
    } else if (isInserting) {
      context.missing(_datetimeMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EggRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EggRecord(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      datetime:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}datetime'],
          )!,
      quantity:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}quantity'],
          )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}created_at'],
          )!,
    );
  }

  @override
  $EggRecordsTable createAlias(String alias) {
    return $EggRecordsTable(attachedDatabase, alias);
  }
}

class EggRecord extends DataClass implements Insertable<EggRecord> {
  final int id;
  final DateTime datetime;
  final int quantity;
  final String? notes;
  final DateTime createdAt;
  const EggRecord({
    required this.id,
    required this.datetime,
    required this.quantity,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['datetime'] = Variable<DateTime>(datetime);
    map['quantity'] = Variable<int>(quantity);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  EggRecordsCompanion toCompanion(bool nullToAbsent) {
    return EggRecordsCompanion(
      id: Value(id),
      datetime: Value(datetime),
      quantity: Value(quantity),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory EggRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EggRecord(
      id: serializer.fromJson<int>(json['id']),
      datetime: serializer.fromJson<DateTime>(json['datetime']),
      quantity: serializer.fromJson<int>(json['quantity']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'datetime': serializer.toJson<DateTime>(datetime),
      'quantity': serializer.toJson<int>(quantity),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  EggRecord copyWith({
    int? id,
    DateTime? datetime,
    int? quantity,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => EggRecord(
    id: id ?? this.id,
    datetime: datetime ?? this.datetime,
    quantity: quantity ?? this.quantity,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  EggRecord copyWithCompanion(EggRecordsCompanion data) {
    return EggRecord(
      id: data.id.present ? data.id.value : this.id,
      datetime: data.datetime.present ? data.datetime.value : this.datetime,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EggRecord(')
          ..write('id: $id, ')
          ..write('datetime: $datetime, ')
          ..write('quantity: $quantity, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, datetime, quantity, notes, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EggRecord &&
          other.id == this.id &&
          other.datetime == this.datetime &&
          other.quantity == this.quantity &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class EggRecordsCompanion extends UpdateCompanion<EggRecord> {
  final Value<int> id;
  final Value<DateTime> datetime;
  final Value<int> quantity;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  const EggRecordsCompanion({
    this.id = const Value.absent(),
    this.datetime = const Value.absent(),
    this.quantity = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  EggRecordsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime datetime,
    required int quantity,
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : datetime = Value(datetime),
       quantity = Value(quantity);
  static Insertable<EggRecord> custom({
    Expression<int>? id,
    Expression<DateTime>? datetime,
    Expression<int>? quantity,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (datetime != null) 'datetime': datetime,
      if (quantity != null) 'quantity': quantity,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  EggRecordsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? datetime,
    Value<int>? quantity,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
  }) {
    return EggRecordsCompanion(
      id: id ?? this.id,
      datetime: datetime ?? this.datetime,
      quantity: quantity ?? this.quantity,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (datetime.present) {
      map['datetime'] = Variable<DateTime>(datetime.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EggRecordsCompanion(')
          ..write('id: $id, ')
          ..write('datetime: $datetime, ')
          ..write('quantity: $quantity, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $TransactionsTable extends Transactions
    with TableInfo<$TransactionsTable, Transaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionsTable(this.attachedDatabase, [this._alias]);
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
  @override
  late final GeneratedColumnWithTypeConverter<TransactionType, String> type =
      GeneratedColumn<String>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TransactionType>($TransactionsTable.$convertertype);
  static const VerificationMeta _conceptMeta = const VerificationMeta(
    'concept',
  );
  @override
  late final GeneratedColumn<String> concept = GeneratedColumn<String>(
    'concept',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 200,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subcategoriesMeta = const VerificationMeta(
    'subcategories',
  );
  @override
  late final GeneratedColumn<String> subcategories = GeneratedColumn<String>(
    'subcategories',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _flockIdMeta = const VerificationMeta(
    'flockId',
  );
  @override
  late final GeneratedColumn<int> flockId = GeneratedColumn<int>(
    'flock_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES flocks (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    type,
    concept,
    amount,
    category,
    subcategories,
    flockId,
    quantity,
    date,
    description,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Transaction> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('concept')) {
      context.handle(
        _conceptMeta,
        concept.isAcceptableOrUnknown(data['concept']!, _conceptMeta),
      );
    } else if (isInserting) {
      context.missing(_conceptMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('subcategories')) {
      context.handle(
        _subcategoriesMeta,
        subcategories.isAcceptableOrUnknown(
          data['subcategories']!,
          _subcategoriesMeta,
        ),
      );
    }
    if (data.containsKey('flock_id')) {
      context.handle(
        _flockIdMeta,
        flockId.isAcceptableOrUnknown(data['flock_id']!, _flockIdMeta),
      );
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Transaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Transaction(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      type: $TransactionsTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}type'],
        )!,
      ),
      concept:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}concept'],
          )!,
      amount:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}amount'],
          )!,
      category:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}category'],
          )!,
      subcategories: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subcategories'],
      ),
      flockId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}flock_id'],
      ),
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      ),
      date:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}date'],
          )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}created_at'],
          )!,
    );
  }

  @override
  $TransactionsTable createAlias(String alias) {
    return $TransactionsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TransactionType, String, String> $convertertype =
      const EnumNameConverter<TransactionType>(TransactionType.values);
}

class Transaction extends DataClass implements Insertable<Transaction> {
  final int id;
  final TransactionType type;
  final String concept;
  final double amount;
  final String category;
  final String? subcategories;
  final int? flockId;
  final int? quantity;
  final DateTime date;
  final String? description;
  final DateTime createdAt;
  const Transaction({
    required this.id,
    required this.type,
    required this.concept,
    required this.amount,
    required this.category,
    this.subcategories,
    this.flockId,
    this.quantity,
    required this.date,
    this.description,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    {
      map['type'] = Variable<String>(
        $TransactionsTable.$convertertype.toSql(type),
      );
    }
    map['concept'] = Variable<String>(concept);
    map['amount'] = Variable<double>(amount);
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || subcategories != null) {
      map['subcategories'] = Variable<String>(subcategories);
    }
    if (!nullToAbsent || flockId != null) {
      map['flock_id'] = Variable<int>(flockId);
    }
    if (!nullToAbsent || quantity != null) {
      map['quantity'] = Variable<int>(quantity);
    }
    map['date'] = Variable<DateTime>(date);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  TransactionsCompanion toCompanion(bool nullToAbsent) {
    return TransactionsCompanion(
      id: Value(id),
      type: Value(type),
      concept: Value(concept),
      amount: Value(amount),
      category: Value(category),
      subcategories:
          subcategories == null && nullToAbsent
              ? const Value.absent()
              : Value(subcategories),
      flockId:
          flockId == null && nullToAbsent
              ? const Value.absent()
              : Value(flockId),
      quantity:
          quantity == null && nullToAbsent
              ? const Value.absent()
              : Value(quantity),
      date: Value(date),
      description:
          description == null && nullToAbsent
              ? const Value.absent()
              : Value(description),
      createdAt: Value(createdAt),
    );
  }

  factory Transaction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Transaction(
      id: serializer.fromJson<int>(json['id']),
      type: $TransactionsTable.$convertertype.fromJson(
        serializer.fromJson<String>(json['type']),
      ),
      concept: serializer.fromJson<String>(json['concept']),
      amount: serializer.fromJson<double>(json['amount']),
      category: serializer.fromJson<String>(json['category']),
      subcategories: serializer.fromJson<String?>(json['subcategories']),
      flockId: serializer.fromJson<int?>(json['flockId']),
      quantity: serializer.fromJson<int?>(json['quantity']),
      date: serializer.fromJson<DateTime>(json['date']),
      description: serializer.fromJson<String?>(json['description']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'type': serializer.toJson<String>(
        $TransactionsTable.$convertertype.toJson(type),
      ),
      'concept': serializer.toJson<String>(concept),
      'amount': serializer.toJson<double>(amount),
      'category': serializer.toJson<String>(category),
      'subcategories': serializer.toJson<String?>(subcategories),
      'flockId': serializer.toJson<int?>(flockId),
      'quantity': serializer.toJson<int?>(quantity),
      'date': serializer.toJson<DateTime>(date),
      'description': serializer.toJson<String?>(description),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Transaction copyWith({
    int? id,
    TransactionType? type,
    String? concept,
    double? amount,
    String? category,
    Value<String?> subcategories = const Value.absent(),
    Value<int?> flockId = const Value.absent(),
    Value<int?> quantity = const Value.absent(),
    DateTime? date,
    Value<String?> description = const Value.absent(),
    DateTime? createdAt,
  }) => Transaction(
    id: id ?? this.id,
    type: type ?? this.type,
    concept: concept ?? this.concept,
    amount: amount ?? this.amount,
    category: category ?? this.category,
    subcategories:
        subcategories.present ? subcategories.value : this.subcategories,
    flockId: flockId.present ? flockId.value : this.flockId,
    quantity: quantity.present ? quantity.value : this.quantity,
    date: date ?? this.date,
    description: description.present ? description.value : this.description,
    createdAt: createdAt ?? this.createdAt,
  );
  Transaction copyWithCompanion(TransactionsCompanion data) {
    return Transaction(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      concept: data.concept.present ? data.concept.value : this.concept,
      amount: data.amount.present ? data.amount.value : this.amount,
      category: data.category.present ? data.category.value : this.category,
      subcategories:
          data.subcategories.present
              ? data.subcategories.value
              : this.subcategories,
      flockId: data.flockId.present ? data.flockId.value : this.flockId,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      date: data.date.present ? data.date.value : this.date,
      description:
          data.description.present ? data.description.value : this.description,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Transaction(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('concept: $concept, ')
          ..write('amount: $amount, ')
          ..write('category: $category, ')
          ..write('subcategories: $subcategories, ')
          ..write('flockId: $flockId, ')
          ..write('quantity: $quantity, ')
          ..write('date: $date, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    type,
    concept,
    amount,
    category,
    subcategories,
    flockId,
    quantity,
    date,
    description,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Transaction &&
          other.id == this.id &&
          other.type == this.type &&
          other.concept == this.concept &&
          other.amount == this.amount &&
          other.category == this.category &&
          other.subcategories == this.subcategories &&
          other.flockId == this.flockId &&
          other.quantity == this.quantity &&
          other.date == this.date &&
          other.description == this.description &&
          other.createdAt == this.createdAt);
}

class TransactionsCompanion extends UpdateCompanion<Transaction> {
  final Value<int> id;
  final Value<TransactionType> type;
  final Value<String> concept;
  final Value<double> amount;
  final Value<String> category;
  final Value<String?> subcategories;
  final Value<int?> flockId;
  final Value<int?> quantity;
  final Value<DateTime> date;
  final Value<String?> description;
  final Value<DateTime> createdAt;
  const TransactionsCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.concept = const Value.absent(),
    this.amount = const Value.absent(),
    this.category = const Value.absent(),
    this.subcategories = const Value.absent(),
    this.flockId = const Value.absent(),
    this.quantity = const Value.absent(),
    this.date = const Value.absent(),
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  TransactionsCompanion.insert({
    this.id = const Value.absent(),
    required TransactionType type,
    required String concept,
    required double amount,
    required String category,
    this.subcategories = const Value.absent(),
    this.flockId = const Value.absent(),
    this.quantity = const Value.absent(),
    required DateTime date,
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : type = Value(type),
       concept = Value(concept),
       amount = Value(amount),
       category = Value(category),
       date = Value(date);
  static Insertable<Transaction> custom({
    Expression<int>? id,
    Expression<String>? type,
    Expression<String>? concept,
    Expression<double>? amount,
    Expression<String>? category,
    Expression<String>? subcategories,
    Expression<int>? flockId,
    Expression<int>? quantity,
    Expression<DateTime>? date,
    Expression<String>? description,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (concept != null) 'concept': concept,
      if (amount != null) 'amount': amount,
      if (category != null) 'category': category,
      if (subcategories != null) 'subcategories': subcategories,
      if (flockId != null) 'flock_id': flockId,
      if (quantity != null) 'quantity': quantity,
      if (date != null) 'date': date,
      if (description != null) 'description': description,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  TransactionsCompanion copyWith({
    Value<int>? id,
    Value<TransactionType>? type,
    Value<String>? concept,
    Value<double>? amount,
    Value<String>? category,
    Value<String?>? subcategories,
    Value<int?>? flockId,
    Value<int?>? quantity,
    Value<DateTime>? date,
    Value<String?>? description,
    Value<DateTime>? createdAt,
  }) {
    return TransactionsCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      concept: concept ?? this.concept,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      subcategories: subcategories ?? this.subcategories,
      flockId: flockId ?? this.flockId,
      quantity: quantity ?? this.quantity,
      date: date ?? this.date,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(
        $TransactionsTable.$convertertype.toSql(type.value),
      );
    }
    if (concept.present) {
      map['concept'] = Variable<String>(concept.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (subcategories.present) {
      map['subcategories'] = Variable<String>(subcategories.value);
    }
    if (flockId.present) {
      map['flock_id'] = Variable<int>(flockId.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionsCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('concept: $concept, ')
          ..write('amount: $amount, ')
          ..write('category: $category, ')
          ..write('subcategories: $subcategories, ')
          ..write('flockId: $flockId, ')
          ..write('quantity: $quantity, ')
          ..write('date: $date, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FlocksTable flocks = $FlocksTable(this);
  late final $FlockCompositionsTable flockCompositions =
      $FlockCompositionsTable(this);
  late final $FlockEventsTable flockEvents = $FlockEventsTable(this);
  late final $EggRecordsTable eggRecords = $EggRecordsTable(this);
  late final $TransactionsTable transactions = $TransactionsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    flocks,
    flockCompositions,
    flockEvents,
    eggRecords,
    transactions,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'flocks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('flock_compositions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'flocks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('flock_events', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'flocks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('transactions', kind: UpdateKind.update)],
    ),
  ]);
}

typedef $$FlocksTableCreateCompanionBuilder =
    FlocksCompanion Function({
      Value<int> id,
      required FlockPurpose purpose,
      required String species,
      required String breed,
      required DateTime acquisitionDate,
      Value<int> initialAgeInDays,
      required int initialQuantity,
      required int currentQuantity,
      Value<int> mortalityCount,
      Value<String?> source,
      Value<double?> purchasePrice,
      Value<String?> description,
      Value<String?> notes,
      Value<FlockStatus> status,
      Value<DateTime> createdAt,
    });
typedef $$FlocksTableUpdateCompanionBuilder =
    FlocksCompanion Function({
      Value<int> id,
      Value<FlockPurpose> purpose,
      Value<String> species,
      Value<String> breed,
      Value<DateTime> acquisitionDate,
      Value<int> initialAgeInDays,
      Value<int> initialQuantity,
      Value<int> currentQuantity,
      Value<int> mortalityCount,
      Value<String?> source,
      Value<double?> purchasePrice,
      Value<String?> description,
      Value<String?> notes,
      Value<FlockStatus> status,
      Value<DateTime> createdAt,
    });

final class $$FlocksTableReferences
    extends BaseReferences<_$AppDatabase, $FlocksTable, Flock> {
  $$FlocksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$FlockCompositionsTable, List<FlockComposition>>
  _flockCompositionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.flockCompositions,
        aliasName: $_aliasNameGenerator(
          db.flocks.id,
          db.flockCompositions.flockId,
        ),
      );

  $$FlockCompositionsTableProcessedTableManager get flockCompositionsRefs {
    final manager = $$FlockCompositionsTableTableManager(
      $_db,
      $_db.flockCompositions,
    ).filter((f) => f.flockId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _flockCompositionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FlockEventsTable, List<FlockEvent>>
  _flockEventsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.flockEvents,
    aliasName: $_aliasNameGenerator(db.flocks.id, db.flockEvents.flockId),
  );

  $$FlockEventsTableProcessedTableManager get flockEventsRefs {
    final manager = $$FlockEventsTableTableManager(
      $_db,
      $_db.flockEvents,
    ).filter((f) => f.flockId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_flockEventsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TransactionsTable, List<Transaction>>
  _transactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transactions,
    aliasName: $_aliasNameGenerator(db.flocks.id, db.transactions.flockId),
  );

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.flockId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FlocksTableFilterComposer
    extends Composer<_$AppDatabase, $FlocksTable> {
  $$FlocksTableFilterComposer({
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

  ColumnWithTypeConverterFilters<FlockPurpose, FlockPurpose, String>
  get purpose => $composableBuilder(
    column: $table.purpose,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get species => $composableBuilder(
    column: $table.species,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get breed => $composableBuilder(
    column: $table.breed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get acquisitionDate => $composableBuilder(
    column: $table.acquisitionDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get initialAgeInDays => $composableBuilder(
    column: $table.initialAgeInDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get initialQuantity => $composableBuilder(
    column: $table.initialQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentQuantity => $composableBuilder(
    column: $table.currentQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mortalityCount => $composableBuilder(
    column: $table.mortalityCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get purchasePrice => $composableBuilder(
    column: $table.purchasePrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<FlockStatus, FlockStatus, String> get status =>
      $composableBuilder(
        column: $table.status,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> flockCompositionsRefs(
    Expression<bool> Function($$FlockCompositionsTableFilterComposer f) f,
  ) {
    final $$FlockCompositionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.flockCompositions,
      getReferencedColumn: (t) => t.flockId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlockCompositionsTableFilterComposer(
            $db: $db,
            $table: $db.flockCompositions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> flockEventsRefs(
    Expression<bool> Function($$FlockEventsTableFilterComposer f) f,
  ) {
    final $$FlockEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.flockEvents,
      getReferencedColumn: (t) => t.flockId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlockEventsTableFilterComposer(
            $db: $db,
            $table: $db.flockEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> transactionsRefs(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.flockId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FlocksTableOrderingComposer
    extends Composer<_$AppDatabase, $FlocksTable> {
  $$FlocksTableOrderingComposer({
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

  ColumnOrderings<String> get purpose => $composableBuilder(
    column: $table.purpose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get species => $composableBuilder(
    column: $table.species,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get breed => $composableBuilder(
    column: $table.breed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get acquisitionDate => $composableBuilder(
    column: $table.acquisitionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get initialAgeInDays => $composableBuilder(
    column: $table.initialAgeInDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get initialQuantity => $composableBuilder(
    column: $table.initialQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentQuantity => $composableBuilder(
    column: $table.currentQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mortalityCount => $composableBuilder(
    column: $table.mortalityCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get purchasePrice => $composableBuilder(
    column: $table.purchasePrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FlocksTableAnnotationComposer
    extends Composer<_$AppDatabase, $FlocksTable> {
  $$FlocksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<FlockPurpose, String> get purpose =>
      $composableBuilder(column: $table.purpose, builder: (column) => column);

  GeneratedColumn<String> get species =>
      $composableBuilder(column: $table.species, builder: (column) => column);

  GeneratedColumn<String> get breed =>
      $composableBuilder(column: $table.breed, builder: (column) => column);

  GeneratedColumn<DateTime> get acquisitionDate => $composableBuilder(
    column: $table.acquisitionDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get initialAgeInDays => $composableBuilder(
    column: $table.initialAgeInDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get initialQuantity => $composableBuilder(
    column: $table.initialQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currentQuantity => $composableBuilder(
    column: $table.currentQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<int> get mortalityCount => $composableBuilder(
    column: $table.mortalityCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<double> get purchasePrice => $composableBuilder(
    column: $table.purchasePrice,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumnWithTypeConverter<FlockStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> flockCompositionsRefs<T extends Object>(
    Expression<T> Function($$FlockCompositionsTableAnnotationComposer a) f,
  ) {
    final $$FlockCompositionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.flockCompositions,
          getReferencedColumn: (t) => t.flockId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$FlockCompositionsTableAnnotationComposer(
                $db: $db,
                $table: $db.flockCompositions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> flockEventsRefs<T extends Object>(
    Expression<T> Function($$FlockEventsTableAnnotationComposer a) f,
  ) {
    final $$FlockEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.flockEvents,
      getReferencedColumn: (t) => t.flockId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlockEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.flockEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> transactionsRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.flockId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FlocksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FlocksTable,
          Flock,
          $$FlocksTableFilterComposer,
          $$FlocksTableOrderingComposer,
          $$FlocksTableAnnotationComposer,
          $$FlocksTableCreateCompanionBuilder,
          $$FlocksTableUpdateCompanionBuilder,
          (Flock, $$FlocksTableReferences),
          Flock,
          PrefetchHooks Function({
            bool flockCompositionsRefs,
            bool flockEventsRefs,
            bool transactionsRefs,
          })
        > {
  $$FlocksTableTableManager(_$AppDatabase db, $FlocksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$FlocksTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$FlocksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$FlocksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<FlockPurpose> purpose = const Value.absent(),
                Value<String> species = const Value.absent(),
                Value<String> breed = const Value.absent(),
                Value<DateTime> acquisitionDate = const Value.absent(),
                Value<int> initialAgeInDays = const Value.absent(),
                Value<int> initialQuantity = const Value.absent(),
                Value<int> currentQuantity = const Value.absent(),
                Value<int> mortalityCount = const Value.absent(),
                Value<String?> source = const Value.absent(),
                Value<double?> purchasePrice = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<FlockStatus> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => FlocksCompanion(
                id: id,
                purpose: purpose,
                species: species,
                breed: breed,
                acquisitionDate: acquisitionDate,
                initialAgeInDays: initialAgeInDays,
                initialQuantity: initialQuantity,
                currentQuantity: currentQuantity,
                mortalityCount: mortalityCount,
                source: source,
                purchasePrice: purchasePrice,
                description: description,
                notes: notes,
                status: status,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required FlockPurpose purpose,
                required String species,
                required String breed,
                required DateTime acquisitionDate,
                Value<int> initialAgeInDays = const Value.absent(),
                required int initialQuantity,
                required int currentQuantity,
                Value<int> mortalityCount = const Value.absent(),
                Value<String?> source = const Value.absent(),
                Value<double?> purchasePrice = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<FlockStatus> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => FlocksCompanion.insert(
                id: id,
                purpose: purpose,
                species: species,
                breed: breed,
                acquisitionDate: acquisitionDate,
                initialAgeInDays: initialAgeInDays,
                initialQuantity: initialQuantity,
                currentQuantity: currentQuantity,
                mortalityCount: mortalityCount,
                source: source,
                purchasePrice: purchasePrice,
                description: description,
                notes: notes,
                status: status,
                createdAt: createdAt,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$FlocksTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            flockCompositionsRefs = false,
            flockEventsRefs = false,
            transactionsRefs = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (flockCompositionsRefs) db.flockCompositions,
                if (flockEventsRefs) db.flockEvents,
                if (transactionsRefs) db.transactions,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (flockCompositionsRefs)
                    await $_getPrefetchedData<
                      Flock,
                      $FlocksTable,
                      FlockComposition
                    >(
                      currentTable: table,
                      referencedTable: $$FlocksTableReferences
                          ._flockCompositionsRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$FlocksTableReferences(
                                db,
                                table,
                                p0,
                              ).flockCompositionsRefs,
                      referencedItemsForCurrentItem:
                          (item, referencedItems) => referencedItems.where(
                            (e) => e.flockId == item.id,
                          ),
                      typedResults: items,
                    ),
                  if (flockEventsRefs)
                    await $_getPrefetchedData<Flock, $FlocksTable, FlockEvent>(
                      currentTable: table,
                      referencedTable: $$FlocksTableReferences
                          ._flockEventsRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$FlocksTableReferences(
                                db,
                                table,
                                p0,
                              ).flockEventsRefs,
                      referencedItemsForCurrentItem:
                          (item, referencedItems) => referencedItems.where(
                            (e) => e.flockId == item.id,
                          ),
                      typedResults: items,
                    ),
                  if (transactionsRefs)
                    await $_getPrefetchedData<Flock, $FlocksTable, Transaction>(
                      currentTable: table,
                      referencedTable: $$FlocksTableReferences
                          ._transactionsRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$FlocksTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionsRefs,
                      referencedItemsForCurrentItem:
                          (item, referencedItems) => referencedItems.where(
                            (e) => e.flockId == item.id,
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

typedef $$FlocksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FlocksTable,
      Flock,
      $$FlocksTableFilterComposer,
      $$FlocksTableOrderingComposer,
      $$FlocksTableAnnotationComposer,
      $$FlocksTableCreateCompanionBuilder,
      $$FlocksTableUpdateCompanionBuilder,
      (Flock, $$FlocksTableReferences),
      Flock,
      PrefetchHooks Function({
        bool flockCompositionsRefs,
        bool flockEventsRefs,
        bool transactionsRefs,
      })
    >;
typedef $$FlockCompositionsTableCreateCompanionBuilder =
    FlockCompositionsCompanion Function({
      Value<int> id,
      required int flockId,
      required DateTime date,
      required FlockCategory category,
      required int quantity,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });
typedef $$FlockCompositionsTableUpdateCompanionBuilder =
    FlockCompositionsCompanion Function({
      Value<int> id,
      Value<int> flockId,
      Value<DateTime> date,
      Value<FlockCategory> category,
      Value<int> quantity,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });

final class $$FlockCompositionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $FlockCompositionsTable,
          FlockComposition
        > {
  $$FlockCompositionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $FlocksTable _flockIdTable(_$AppDatabase db) => db.flocks.createAlias(
    $_aliasNameGenerator(db.flockCompositions.flockId, db.flocks.id),
  );

  $$FlocksTableProcessedTableManager get flockId {
    final $_column = $_itemColumn<int>('flock_id')!;

    final manager = $$FlocksTableTableManager(
      $_db,
      $_db.flocks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_flockIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FlockCompositionsTableFilterComposer
    extends Composer<_$AppDatabase, $FlockCompositionsTable> {
  $$FlockCompositionsTableFilterComposer({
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

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<FlockCategory, FlockCategory, String>
  get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$FlocksTableFilterComposer get flockId {
    final $$FlocksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.flockId,
      referencedTable: $db.flocks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlocksTableFilterComposer(
            $db: $db,
            $table: $db.flocks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FlockCompositionsTableOrderingComposer
    extends Composer<_$AppDatabase, $FlockCompositionsTable> {
  $$FlockCompositionsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$FlocksTableOrderingComposer get flockId {
    final $$FlocksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.flockId,
      referencedTable: $db.flocks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlocksTableOrderingComposer(
            $db: $db,
            $table: $db.flocks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FlockCompositionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FlockCompositionsTable> {
  $$FlockCompositionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumnWithTypeConverter<FlockCategory, String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$FlocksTableAnnotationComposer get flockId {
    final $$FlocksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.flockId,
      referencedTable: $db.flocks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlocksTableAnnotationComposer(
            $db: $db,
            $table: $db.flocks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FlockCompositionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FlockCompositionsTable,
          FlockComposition,
          $$FlockCompositionsTableFilterComposer,
          $$FlockCompositionsTableOrderingComposer,
          $$FlockCompositionsTableAnnotationComposer,
          $$FlockCompositionsTableCreateCompanionBuilder,
          $$FlockCompositionsTableUpdateCompanionBuilder,
          (FlockComposition, $$FlockCompositionsTableReferences),
          FlockComposition,
          PrefetchHooks Function({bool flockId})
        > {
  $$FlockCompositionsTableTableManager(
    _$AppDatabase db,
    $FlockCompositionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$FlockCompositionsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$FlockCompositionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$FlockCompositionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> flockId = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<FlockCategory> category = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => FlockCompositionsCompanion(
                id: id,
                flockId: flockId,
                date: date,
                category: category,
                quantity: quantity,
                notes: notes,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int flockId,
                required DateTime date,
                required FlockCategory category,
                required int quantity,
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => FlockCompositionsCompanion.insert(
                id: id,
                flockId: flockId,
                date: date,
                category: category,
                quantity: quantity,
                notes: notes,
                createdAt: createdAt,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$FlockCompositionsTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({flockId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                if (flockId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.flockId,
                            referencedTable: $$FlockCompositionsTableReferences
                                ._flockIdTable(db),
                            referencedColumn:
                                $$FlockCompositionsTableReferences
                                    ._flockIdTable(db)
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

typedef $$FlockCompositionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FlockCompositionsTable,
      FlockComposition,
      $$FlockCompositionsTableFilterComposer,
      $$FlockCompositionsTableOrderingComposer,
      $$FlockCompositionsTableAnnotationComposer,
      $$FlockCompositionsTableCreateCompanionBuilder,
      $$FlockCompositionsTableUpdateCompanionBuilder,
      (FlockComposition, $$FlockCompositionsTableReferences),
      FlockComposition,
      PrefetchHooks Function({bool flockId})
    >;
typedef $$FlockEventsTableCreateCompanionBuilder =
    FlockEventsCompanion Function({
      Value<int> id,
      required int flockId,
      required FlockEventType eventType,
      required DateTime date,
      required int quantityAffected,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });
typedef $$FlockEventsTableUpdateCompanionBuilder =
    FlockEventsCompanion Function({
      Value<int> id,
      Value<int> flockId,
      Value<FlockEventType> eventType,
      Value<DateTime> date,
      Value<int> quantityAffected,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });

final class $$FlockEventsTableReferences
    extends BaseReferences<_$AppDatabase, $FlockEventsTable, FlockEvent> {
  $$FlockEventsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $FlocksTable _flockIdTable(_$AppDatabase db) => db.flocks.createAlias(
    $_aliasNameGenerator(db.flockEvents.flockId, db.flocks.id),
  );

  $$FlocksTableProcessedTableManager get flockId {
    final $_column = $_itemColumn<int>('flock_id')!;

    final manager = $$FlocksTableTableManager(
      $_db,
      $_db.flocks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_flockIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FlockEventsTableFilterComposer
    extends Composer<_$AppDatabase, $FlockEventsTable> {
  $$FlockEventsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<FlockEventType, FlockEventType, String>
  get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantityAffected => $composableBuilder(
    column: $table.quantityAffected,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$FlocksTableFilterComposer get flockId {
    final $$FlocksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.flockId,
      referencedTable: $db.flocks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlocksTableFilterComposer(
            $db: $db,
            $table: $db.flocks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FlockEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $FlockEventsTable> {
  $$FlockEventsTableOrderingComposer({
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

  ColumnOrderings<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantityAffected => $composableBuilder(
    column: $table.quantityAffected,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$FlocksTableOrderingComposer get flockId {
    final $$FlocksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.flockId,
      referencedTable: $db.flocks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlocksTableOrderingComposer(
            $db: $db,
            $table: $db.flocks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FlockEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FlockEventsTable> {
  $$FlockEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<FlockEventType, String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get quantityAffected => $composableBuilder(
    column: $table.quantityAffected,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$FlocksTableAnnotationComposer get flockId {
    final $$FlocksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.flockId,
      referencedTable: $db.flocks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlocksTableAnnotationComposer(
            $db: $db,
            $table: $db.flocks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FlockEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FlockEventsTable,
          FlockEvent,
          $$FlockEventsTableFilterComposer,
          $$FlockEventsTableOrderingComposer,
          $$FlockEventsTableAnnotationComposer,
          $$FlockEventsTableCreateCompanionBuilder,
          $$FlockEventsTableUpdateCompanionBuilder,
          (FlockEvent, $$FlockEventsTableReferences),
          FlockEvent,
          PrefetchHooks Function({bool flockId})
        > {
  $$FlockEventsTableTableManager(_$AppDatabase db, $FlockEventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$FlockEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$FlockEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () =>
                  $$FlockEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> flockId = const Value.absent(),
                Value<FlockEventType> eventType = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<int> quantityAffected = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => FlockEventsCompanion(
                id: id,
                flockId: flockId,
                eventType: eventType,
                date: date,
                quantityAffected: quantityAffected,
                notes: notes,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int flockId,
                required FlockEventType eventType,
                required DateTime date,
                required int quantityAffected,
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => FlockEventsCompanion.insert(
                id: id,
                flockId: flockId,
                eventType: eventType,
                date: date,
                quantityAffected: quantityAffected,
                notes: notes,
                createdAt: createdAt,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$FlockEventsTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({flockId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                if (flockId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.flockId,
                            referencedTable: $$FlockEventsTableReferences
                                ._flockIdTable(db),
                            referencedColumn:
                                $$FlockEventsTableReferences
                                    ._flockIdTable(db)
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

typedef $$FlockEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FlockEventsTable,
      FlockEvent,
      $$FlockEventsTableFilterComposer,
      $$FlockEventsTableOrderingComposer,
      $$FlockEventsTableAnnotationComposer,
      $$FlockEventsTableCreateCompanionBuilder,
      $$FlockEventsTableUpdateCompanionBuilder,
      (FlockEvent, $$FlockEventsTableReferences),
      FlockEvent,
      PrefetchHooks Function({bool flockId})
    >;
typedef $$EggRecordsTableCreateCompanionBuilder =
    EggRecordsCompanion Function({
      Value<int> id,
      required DateTime datetime,
      required int quantity,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });
typedef $$EggRecordsTableUpdateCompanionBuilder =
    EggRecordsCompanion Function({
      Value<int> id,
      Value<DateTime> datetime,
      Value<int> quantity,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });

class $$EggRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $EggRecordsTable> {
  $$EggRecordsTableFilterComposer({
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

  ColumnFilters<DateTime> get datetime => $composableBuilder(
    column: $table.datetime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EggRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $EggRecordsTable> {
  $$EggRecordsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get datetime => $composableBuilder(
    column: $table.datetime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EggRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EggRecordsTable> {
  $$EggRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get datetime =>
      $composableBuilder(column: $table.datetime, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$EggRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EggRecordsTable,
          EggRecord,
          $$EggRecordsTableFilterComposer,
          $$EggRecordsTableOrderingComposer,
          $$EggRecordsTableAnnotationComposer,
          $$EggRecordsTableCreateCompanionBuilder,
          $$EggRecordsTableUpdateCompanionBuilder,
          (
            EggRecord,
            BaseReferences<_$AppDatabase, $EggRecordsTable, EggRecord>,
          ),
          EggRecord,
          PrefetchHooks Function()
        > {
  $$EggRecordsTableTableManager(_$AppDatabase db, $EggRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$EggRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$EggRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$EggRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> datetime = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => EggRecordsCompanion(
                id: id,
                datetime: datetime,
                quantity: quantity,
                notes: notes,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime datetime,
                required int quantity,
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => EggRecordsCompanion.insert(
                id: id,
                datetime: datetime,
                quantity: quantity,
                notes: notes,
                createdAt: createdAt,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EggRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EggRecordsTable,
      EggRecord,
      $$EggRecordsTableFilterComposer,
      $$EggRecordsTableOrderingComposer,
      $$EggRecordsTableAnnotationComposer,
      $$EggRecordsTableCreateCompanionBuilder,
      $$EggRecordsTableUpdateCompanionBuilder,
      (EggRecord, BaseReferences<_$AppDatabase, $EggRecordsTable, EggRecord>),
      EggRecord,
      PrefetchHooks Function()
    >;
typedef $$TransactionsTableCreateCompanionBuilder =
    TransactionsCompanion Function({
      Value<int> id,
      required TransactionType type,
      required String concept,
      required double amount,
      required String category,
      Value<String?> subcategories,
      Value<int?> flockId,
      Value<int?> quantity,
      required DateTime date,
      Value<String?> description,
      Value<DateTime> createdAt,
    });
typedef $$TransactionsTableUpdateCompanionBuilder =
    TransactionsCompanion Function({
      Value<int> id,
      Value<TransactionType> type,
      Value<String> concept,
      Value<double> amount,
      Value<String> category,
      Value<String?> subcategories,
      Value<int?> flockId,
      Value<int?> quantity,
      Value<DateTime> date,
      Value<String?> description,
      Value<DateTime> createdAt,
    });

final class $$TransactionsTableReferences
    extends BaseReferences<_$AppDatabase, $TransactionsTable, Transaction> {
  $$TransactionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $FlocksTable _flockIdTable(_$AppDatabase db) => db.flocks.createAlias(
    $_aliasNameGenerator(db.transactions.flockId, db.flocks.id),
  );

  $$FlocksTableProcessedTableManager? get flockId {
    final $_column = $_itemColumn<int>('flock_id');
    if ($_column == null) return null;
    final manager = $$FlocksTableTableManager(
      $_db,
      $_db.flocks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_flockIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<TransactionType, TransactionType, String>
  get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get concept => $composableBuilder(
    column: $table.concept,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subcategories => $composableBuilder(
    column: $table.subcategories,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$FlocksTableFilterComposer get flockId {
    final $$FlocksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.flockId,
      referencedTable: $db.flocks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlocksTableFilterComposer(
            $db: $db,
            $table: $db.flocks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableOrderingComposer({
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

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get concept => $composableBuilder(
    column: $table.concept,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subcategories => $composableBuilder(
    column: $table.subcategories,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$FlocksTableOrderingComposer get flockId {
    final $$FlocksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.flockId,
      referencedTable: $db.flocks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlocksTableOrderingComposer(
            $db: $db,
            $table: $db.flocks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TransactionType, String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get concept =>
      $composableBuilder(column: $table.concept, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get subcategories => $composableBuilder(
    column: $table.subcategories,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$FlocksTableAnnotationComposer get flockId {
    final $$FlocksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.flockId,
      referencedTable: $db.flocks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlocksTableAnnotationComposer(
            $db: $db,
            $table: $db.flocks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransactionsTable,
          Transaction,
          $$TransactionsTableFilterComposer,
          $$TransactionsTableOrderingComposer,
          $$TransactionsTableAnnotationComposer,
          $$TransactionsTableCreateCompanionBuilder,
          $$TransactionsTableUpdateCompanionBuilder,
          (Transaction, $$TransactionsTableReferences),
          Transaction,
          PrefetchHooks Function({bool flockId})
        > {
  $$TransactionsTableTableManager(_$AppDatabase db, $TransactionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$TransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$TransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () =>
                  $$TransactionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<TransactionType> type = const Value.absent(),
                Value<String> concept = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String?> subcategories = const Value.absent(),
                Value<int?> flockId = const Value.absent(),
                Value<int?> quantity = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => TransactionsCompanion(
                id: id,
                type: type,
                concept: concept,
                amount: amount,
                category: category,
                subcategories: subcategories,
                flockId: flockId,
                quantity: quantity,
                date: date,
                description: description,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required TransactionType type,
                required String concept,
                required double amount,
                required String category,
                Value<String?> subcategories = const Value.absent(),
                Value<int?> flockId = const Value.absent(),
                Value<int?> quantity = const Value.absent(),
                required DateTime date,
                Value<String?> description = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => TransactionsCompanion.insert(
                id: id,
                type: type,
                concept: concept,
                amount: amount,
                category: category,
                subcategories: subcategories,
                flockId: flockId,
                quantity: quantity,
                date: date,
                description: description,
                createdAt: createdAt,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$TransactionsTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({flockId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                if (flockId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.flockId,
                            referencedTable: $$TransactionsTableReferences
                                ._flockIdTable(db),
                            referencedColumn:
                                $$TransactionsTableReferences
                                    ._flockIdTable(db)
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

typedef $$TransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransactionsTable,
      Transaction,
      $$TransactionsTableFilterComposer,
      $$TransactionsTableOrderingComposer,
      $$TransactionsTableAnnotationComposer,
      $$TransactionsTableCreateCompanionBuilder,
      $$TransactionsTableUpdateCompanionBuilder,
      (Transaction, $$TransactionsTableReferences),
      Transaction,
      PrefetchHooks Function({bool flockId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FlocksTableTableManager get flocks =>
      $$FlocksTableTableManager(_db, _db.flocks);
  $$FlockCompositionsTableTableManager get flockCompositions =>
      $$FlockCompositionsTableTableManager(_db, _db.flockCompositions);
  $$FlockEventsTableTableManager get flockEvents =>
      $$FlockEventsTableTableManager(_db, _db.flockEvents);
  $$EggRecordsTableTableManager get eggRecords =>
      $$EggRecordsTableTableManager(_db, _db.eggRecords);
  $$TransactionsTableTableManager get transactions =>
      $$TransactionsTableTableManager(_db, _db.transactions);
}
