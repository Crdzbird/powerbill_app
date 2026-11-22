// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'powerbill_database.dart';

// ignore_for_file: type=lint
class $PriceSourcesTable extends PriceSources
    with TableInfo<$PriceSourcesTable, PriceSourceEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PriceSourcesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('EUR/kWh'),
  );
  static const VerificationMeta _isDefaultMeta = const VerificationMeta(
    'isDefault',
  );
  @override
  late final GeneratedColumn<bool> isDefault = GeneratedColumn<bool>(
    'is_default',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_default" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isSelectableMeta = const VerificationMeta(
    'isSelectable',
  );
  @override
  late final GeneratedColumn<bool> isSelectable = GeneratedColumn<bool>(
    'is_selectable',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_selectable" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    code,
    name,
    kind,
    unit,
    isDefault,
    isSelectable,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'price_sources';
  @override
  VerificationContext validateIntegrity(
    Insertable<PriceSourceEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    }
    if (data.containsKey('is_default')) {
      context.handle(
        _isDefaultMeta,
        isDefault.isAcceptableOrUnknown(data['is_default']!, _isDefaultMeta),
      );
    }
    if (data.containsKey('is_selectable')) {
      context.handle(
        _isSelectableMeta,
        isSelectable.isAcceptableOrUnknown(
          data['is_selectable']!,
          _isSelectableMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {code};
  @override
  PriceSourceEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PriceSourceEntity(
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      isDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_default'],
      )!,
      isSelectable: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_selectable'],
      )!,
    );
  }

  @override
  $PriceSourcesTable createAlias(String alias) {
    return $PriceSourcesTable(attachedDatabase, alias);
  }
}

class PriceSourceEntity extends DataClass
    implements Insertable<PriceSourceEntity> {
  /// The stable identifier the API passes as `?source=`, e.g. `ree_pvpc`.
  final String code;

  /// The human-readable series name.
  final String name;

  /// `regulated` or `wholesale`.
  final String kind;

  /// The display unit, consistently `EUR/kWh`.
  ///
  /// **This is the unit to render**, not the row-level `currency` the price
  /// endpoints return. That field is `"eur"` for the API-backed sources and
  /// `"€/kWh"` for the scraped one — a known backend inconsistency.
  final String unit;

  /// Whether omitting `?source=` selects this series. True for `ree_pvpc`.
  final bool isDefault;

  /// Whether this series should be offered to the user as a choice.
  ///
  /// `tarifaluzhora_pvpc` is the legacy scraped feed, kept only as a
  /// cross-check against `ree_pvpc`, so it is stored but not selectable.
  final bool isSelectable;
  const PriceSourceEntity({
    required this.code,
    required this.name,
    required this.kind,
    required this.unit,
    required this.isDefault,
    required this.isSelectable,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    map['kind'] = Variable<String>(kind);
    map['unit'] = Variable<String>(unit);
    map['is_default'] = Variable<bool>(isDefault);
    map['is_selectable'] = Variable<bool>(isSelectable);
    return map;
  }

  PriceSourcesCompanion toCompanion(bool nullToAbsent) {
    return PriceSourcesCompanion(
      code: Value(code),
      name: Value(name),
      kind: Value(kind),
      unit: Value(unit),
      isDefault: Value(isDefault),
      isSelectable: Value(isSelectable),
    );
  }

  factory PriceSourceEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PriceSourceEntity(
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
      kind: serializer.fromJson<String>(json['kind']),
      unit: serializer.fromJson<String>(json['unit']),
      isDefault: serializer.fromJson<bool>(json['isDefault']),
      isSelectable: serializer.fromJson<bool>(json['isSelectable']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
      'kind': serializer.toJson<String>(kind),
      'unit': serializer.toJson<String>(unit),
      'isDefault': serializer.toJson<bool>(isDefault),
      'isSelectable': serializer.toJson<bool>(isSelectable),
    };
  }

  PriceSourceEntity copyWith({
    String? code,
    String? name,
    String? kind,
    String? unit,
    bool? isDefault,
    bool? isSelectable,
  }) => PriceSourceEntity(
    code: code ?? this.code,
    name: name ?? this.name,
    kind: kind ?? this.kind,
    unit: unit ?? this.unit,
    isDefault: isDefault ?? this.isDefault,
    isSelectable: isSelectable ?? this.isSelectable,
  );
  PriceSourceEntity copyWithCompanion(PriceSourcesCompanion data) {
    return PriceSourceEntity(
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      kind: data.kind.present ? data.kind.value : this.kind,
      unit: data.unit.present ? data.unit.value : this.unit,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
      isSelectable: data.isSelectable.present
          ? data.isSelectable.value
          : this.isSelectable,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PriceSourceEntity(')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('kind: $kind, ')
          ..write('unit: $unit, ')
          ..write('isDefault: $isDefault, ')
          ..write('isSelectable: $isSelectable')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(code, name, kind, unit, isDefault, isSelectable);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PriceSourceEntity &&
          other.code == this.code &&
          other.name == this.name &&
          other.kind == this.kind &&
          other.unit == this.unit &&
          other.isDefault == this.isDefault &&
          other.isSelectable == this.isSelectable);
}

class PriceSourcesCompanion extends UpdateCompanion<PriceSourceEntity> {
  final Value<String> code;
  final Value<String> name;
  final Value<String> kind;
  final Value<String> unit;
  final Value<bool> isDefault;
  final Value<bool> isSelectable;
  final Value<int> rowid;
  const PriceSourcesCompanion({
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.kind = const Value.absent(),
    this.unit = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.isSelectable = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PriceSourcesCompanion.insert({
    required String code,
    this.name = const Value.absent(),
    this.kind = const Value.absent(),
    this.unit = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.isSelectable = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : code = Value(code);
  static Insertable<PriceSourceEntity> custom({
    Expression<String>? code,
    Expression<String>? name,
    Expression<String>? kind,
    Expression<String>? unit,
    Expression<bool>? isDefault,
    Expression<bool>? isSelectable,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (kind != null) 'kind': kind,
      if (unit != null) 'unit': unit,
      if (isDefault != null) 'is_default': isDefault,
      if (isSelectable != null) 'is_selectable': isSelectable,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PriceSourcesCompanion copyWith({
    Value<String>? code,
    Value<String>? name,
    Value<String>? kind,
    Value<String>? unit,
    Value<bool>? isDefault,
    Value<bool>? isSelectable,
    Value<int>? rowid,
  }) {
    return PriceSourcesCompanion(
      code: code ?? this.code,
      name: name ?? this.name,
      kind: kind ?? this.kind,
      unit: unit ?? this.unit,
      isDefault: isDefault ?? this.isDefault,
      isSelectable: isSelectable ?? this.isSelectable,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (isDefault.present) {
      map['is_default'] = Variable<bool>(isDefault.value);
    }
    if (isSelectable.present) {
      map['is_selectable'] = Variable<bool>(isSelectable.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PriceSourcesCompanion(')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('kind: $kind, ')
          ..write('unit: $unit, ')
          ..write('isDefault: $isDefault, ')
          ..write('isSelectable: $isSelectable, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PowerbillsTable extends Powerbills
    with TableInfo<$PowerbillsTable, PowerbillEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PowerbillsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceCodeMeta = const VerificationMeta(
    'sourceCode',
  );
  @override
  late final GeneratedColumn<String> sourceCode = GeneratedColumn<String>(
    'source_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES price_sources (code) ON DELETE CASCADE',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> startsAt =
      GeneratedColumn<int>(
        'starts_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($PowerbillsTable.$converterstartsAt);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> endsAt =
      GeneratedColumn<int>(
        'ends_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($PowerbillsTable.$converterendsAt);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<String> amount = GeneratedColumn<String>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountLabelMeta = const VerificationMeta(
    'amountLabel',
  );
  @override
  late final GeneratedColumn<String> amountLabel = GeneratedColumn<String>(
    'amount_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _amountWithTaxMeta = const VerificationMeta(
    'amountWithTax',
  );
  @override
  late final GeneratedColumn<String> amountWithTax = GeneratedColumn<String>(
    'amount_with_tax',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _amountWithTaxLabelMeta =
      const VerificationMeta('amountWithTaxLabel');
  @override
  late final GeneratedColumn<String> amountWithTaxLabel =
      GeneratedColumn<String>(
        'amount_with_tax_label',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _localDateMeta = const VerificationMeta(
    'localDate',
  );
  @override
  late final GeneratedColumn<String> localDate = GeneratedColumn<String>(
    'local_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localStartTimeMeta = const VerificationMeta(
    'localStartTime',
  );
  @override
  late final GeneratedColumn<String> localStartTime = GeneratedColumn<String>(
    'local_start_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _localEndTimeMeta = const VerificationMeta(
    'localEndTime',
  );
  @override
  late final GeneratedColumn<String> localEndTime = GeneratedColumn<String>(
    'local_end_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _hourLabelMeta = const VerificationMeta(
    'hourLabel',
  );
  @override
  late final GeneratedColumn<String> hourLabel = GeneratedColumn<String>(
    'hour_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _periodLabelMeta = const VerificationMeta(
    'periodLabel',
  );
  @override
  late final GeneratedColumn<String> periodLabel = GeneratedColumn<String>(
    'period_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _labelLanguageMeta = const VerificationMeta(
    'labelLanguage',
  );
  @override
  late final GeneratedColumn<String> labelLanguage = GeneratedColumn<String>(
    'label_language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _cheapestMeta = const VerificationMeta(
    'cheapest',
  );
  @override
  late final GeneratedColumn<bool> cheapest = GeneratedColumn<bool>(
    'cheapest',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("cheapest" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sourceCode,
    startsAt,
    endsAt,
    amount,
    amountLabel,
    amountWithTax,
    amountWithTaxLabel,
    localDate,
    localStartTime,
    localEndTime,
    hourLabel,
    periodLabel,
    labelLanguage,
    cheapest,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'powerbills';
  @override
  VerificationContext validateIntegrity(
    Insertable<PowerbillEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('source_code')) {
      context.handle(
        _sourceCodeMeta,
        sourceCode.isAcceptableOrUnknown(data['source_code']!, _sourceCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceCodeMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('amount_label')) {
      context.handle(
        _amountLabelMeta,
        amountLabel.isAcceptableOrUnknown(
          data['amount_label']!,
          _amountLabelMeta,
        ),
      );
    }
    if (data.containsKey('amount_with_tax')) {
      context.handle(
        _amountWithTaxMeta,
        amountWithTax.isAcceptableOrUnknown(
          data['amount_with_tax']!,
          _amountWithTaxMeta,
        ),
      );
    }
    if (data.containsKey('amount_with_tax_label')) {
      context.handle(
        _amountWithTaxLabelMeta,
        amountWithTaxLabel.isAcceptableOrUnknown(
          data['amount_with_tax_label']!,
          _amountWithTaxLabelMeta,
        ),
      );
    }
    if (data.containsKey('local_date')) {
      context.handle(
        _localDateMeta,
        localDate.isAcceptableOrUnknown(data['local_date']!, _localDateMeta),
      );
    } else if (isInserting) {
      context.missing(_localDateMeta);
    }
    if (data.containsKey('local_start_time')) {
      context.handle(
        _localStartTimeMeta,
        localStartTime.isAcceptableOrUnknown(
          data['local_start_time']!,
          _localStartTimeMeta,
        ),
      );
    }
    if (data.containsKey('local_end_time')) {
      context.handle(
        _localEndTimeMeta,
        localEndTime.isAcceptableOrUnknown(
          data['local_end_time']!,
          _localEndTimeMeta,
        ),
      );
    }
    if (data.containsKey('hour_label')) {
      context.handle(
        _hourLabelMeta,
        hourLabel.isAcceptableOrUnknown(data['hour_label']!, _hourLabelMeta),
      );
    }
    if (data.containsKey('period_label')) {
      context.handle(
        _periodLabelMeta,
        periodLabel.isAcceptableOrUnknown(
          data['period_label']!,
          _periodLabelMeta,
        ),
      );
    }
    if (data.containsKey('label_language')) {
      context.handle(
        _labelLanguageMeta,
        labelLanguage.isAcceptableOrUnknown(
          data['label_language']!,
          _labelLanguageMeta,
        ),
      );
    }
    if (data.containsKey('cheapest')) {
      context.handle(
        _cheapestMeta,
        cheapest.isAcceptableOrUnknown(data['cheapest']!, _cheapestMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PowerbillEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PowerbillEntity(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sourceCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_code'],
      )!,
      startsAt: $PowerbillsTable.$converterstartsAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}starts_at'],
        )!,
      ),
      endsAt: $PowerbillsTable.$converterendsAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}ends_at'],
        )!,
      ),
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}amount'],
      )!,
      amountLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}amount_label'],
      )!,
      amountWithTax: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}amount_with_tax'],
      )!,
      amountWithTaxLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}amount_with_tax_label'],
      )!,
      localDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date'],
      )!,
      localStartTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_start_time'],
      )!,
      localEndTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_end_time'],
      )!,
      hourLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hour_label'],
      )!,
      periodLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}period_label'],
      )!,
      labelLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label_language'],
      )!,
      cheapest: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}cheapest'],
      )!,
    );
  }

  @override
  $PowerbillsTable createAlias(String alias) {
    return $PowerbillsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converterstartsAt =
      const UtcDateTimeConverter();
  static TypeConverter<DateTime, int> $converterendsAt =
      const UtcDateTimeConverter();
}

class PowerbillEntity extends DataClass implements Insertable<PowerbillEntity> {
  /// The interval id.
  ///
  /// The primary key on its own, not composed with [sourceCode]: the API
  /// exposes `GET /api/powerbills/{id}` as a single-interval lookup with no
  /// source parameter, which only works if ids are unique across every series.
  final int id;

  /// The series this interval belongs to.
  ///
  /// A real foreign key. Deleting a source removes its cached prices, so the
  /// cache can never hold orphaned intervals attributed to a series that is
  /// no longer offered.
  final String sourceCode;

  /// Absolute instant this interval begins, held in UTC.
  ///
  /// For ordering and "is this happening now" only — never for display.
  final DateTime startsAt;

  /// Absolute instant this interval ends, held in UTC.
  final DateTime endsAt;

  /// The price as the exact decimal string the API sent, e.g. `"0.20669"`.
  ///
  /// TEXT, not REAL. Prices run to five decimal places, small differences
  /// matter, and they can be negative — a `double` column would quietly round
  /// the fifth decimal away.
  final String amount;

  /// The price rendered for a language, e.g. `"0,23052 €/kWh"`, stored so the
  /// offline read renders like the online one. Language-dependent, and empty
  /// on rows cached before it existed, so every reader falls back to [amount].
  final String amountLabel;

  /// The same price with consumer tax added, as the server computed it.
  ///
  /// Stored rather than derived: the client used to multiply by a hard-coded
  /// 1.21, right until the day Spanish VAT moves by decree. Empty on rows
  /// cached before this column, and on wholesale, where consumer tax does not
  /// apply. Empty rather than zero, since a zero would read as free power.
  final String amountWithTax;

  /// That figure rendered for a language, with [amountLabel]'s caveat.
  final String amountWithTaxLabel;

  /// The tariff day, e.g. `"2026-08-02"`. A date, not a moment.
  ///
  /// The lookup key for every by-day query: a plain string comparison with no
  /// timezone semantics to get wrong.
  final String localDate;

  /// Wall-clock start in the publication zone, e.g. `"12:00"`. Print as-is.
  final String localStartTime;

  /// Wall-clock end in the publication zone, e.g. `"13:00"`. Print as-is.
  final String localEndTime;

  /// The publisher's label, e.g. `"12-13h"` — or `"00:00-00:15"` on the
  /// 15-minute wholesale series. Do not parse it; display it.
  final String hourLabel;

  /// The hour range written for a language, e.g. `"12-1 PM"`. Shown only
  /// while [labelLanguage] is the language on screen, since a row keeps the
  /// language it was fetched in until the next fetch replaces it.
  final String periodLabel;

  /// The `X-Language` tag this row's labels were written in, or empty.
  final String labelLanguage;

  /// Whether this is the cheapest interval of its day.
  final bool cheapest;
  const PowerbillEntity({
    required this.id,
    required this.sourceCode,
    required this.startsAt,
    required this.endsAt,
    required this.amount,
    required this.amountLabel,
    required this.amountWithTax,
    required this.amountWithTaxLabel,
    required this.localDate,
    required this.localStartTime,
    required this.localEndTime,
    required this.hourLabel,
    required this.periodLabel,
    required this.labelLanguage,
    required this.cheapest,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['source_code'] = Variable<String>(sourceCode);
    {
      map['starts_at'] = Variable<int>(
        $PowerbillsTable.$converterstartsAt.toSql(startsAt),
      );
    }
    {
      map['ends_at'] = Variable<int>(
        $PowerbillsTable.$converterendsAt.toSql(endsAt),
      );
    }
    map['amount'] = Variable<String>(amount);
    map['amount_label'] = Variable<String>(amountLabel);
    map['amount_with_tax'] = Variable<String>(amountWithTax);
    map['amount_with_tax_label'] = Variable<String>(amountWithTaxLabel);
    map['local_date'] = Variable<String>(localDate);
    map['local_start_time'] = Variable<String>(localStartTime);
    map['local_end_time'] = Variable<String>(localEndTime);
    map['hour_label'] = Variable<String>(hourLabel);
    map['period_label'] = Variable<String>(periodLabel);
    map['label_language'] = Variable<String>(labelLanguage);
    map['cheapest'] = Variable<bool>(cheapest);
    return map;
  }

  PowerbillsCompanion toCompanion(bool nullToAbsent) {
    return PowerbillsCompanion(
      id: Value(id),
      sourceCode: Value(sourceCode),
      startsAt: Value(startsAt),
      endsAt: Value(endsAt),
      amount: Value(amount),
      amountLabel: Value(amountLabel),
      amountWithTax: Value(amountWithTax),
      amountWithTaxLabel: Value(amountWithTaxLabel),
      localDate: Value(localDate),
      localStartTime: Value(localStartTime),
      localEndTime: Value(localEndTime),
      hourLabel: Value(hourLabel),
      periodLabel: Value(periodLabel),
      labelLanguage: Value(labelLanguage),
      cheapest: Value(cheapest),
    );
  }

  factory PowerbillEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PowerbillEntity(
      id: serializer.fromJson<int>(json['id']),
      sourceCode: serializer.fromJson<String>(json['sourceCode']),
      startsAt: serializer.fromJson<DateTime>(json['startsAt']),
      endsAt: serializer.fromJson<DateTime>(json['endsAt']),
      amount: serializer.fromJson<String>(json['amount']),
      amountLabel: serializer.fromJson<String>(json['amountLabel']),
      amountWithTax: serializer.fromJson<String>(json['amountWithTax']),
      amountWithTaxLabel: serializer.fromJson<String>(
        json['amountWithTaxLabel'],
      ),
      localDate: serializer.fromJson<String>(json['localDate']),
      localStartTime: serializer.fromJson<String>(json['localStartTime']),
      localEndTime: serializer.fromJson<String>(json['localEndTime']),
      hourLabel: serializer.fromJson<String>(json['hourLabel']),
      periodLabel: serializer.fromJson<String>(json['periodLabel']),
      labelLanguage: serializer.fromJson<String>(json['labelLanguage']),
      cheapest: serializer.fromJson<bool>(json['cheapest']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sourceCode': serializer.toJson<String>(sourceCode),
      'startsAt': serializer.toJson<DateTime>(startsAt),
      'endsAt': serializer.toJson<DateTime>(endsAt),
      'amount': serializer.toJson<String>(amount),
      'amountLabel': serializer.toJson<String>(amountLabel),
      'amountWithTax': serializer.toJson<String>(amountWithTax),
      'amountWithTaxLabel': serializer.toJson<String>(amountWithTaxLabel),
      'localDate': serializer.toJson<String>(localDate),
      'localStartTime': serializer.toJson<String>(localStartTime),
      'localEndTime': serializer.toJson<String>(localEndTime),
      'hourLabel': serializer.toJson<String>(hourLabel),
      'periodLabel': serializer.toJson<String>(periodLabel),
      'labelLanguage': serializer.toJson<String>(labelLanguage),
      'cheapest': serializer.toJson<bool>(cheapest),
    };
  }

  PowerbillEntity copyWith({
    int? id,
    String? sourceCode,
    DateTime? startsAt,
    DateTime? endsAt,
    String? amount,
    String? amountLabel,
    String? amountWithTax,
    String? amountWithTaxLabel,
    String? localDate,
    String? localStartTime,
    String? localEndTime,
    String? hourLabel,
    String? periodLabel,
    String? labelLanguage,
    bool? cheapest,
  }) => PowerbillEntity(
    id: id ?? this.id,
    sourceCode: sourceCode ?? this.sourceCode,
    startsAt: startsAt ?? this.startsAt,
    endsAt: endsAt ?? this.endsAt,
    amount: amount ?? this.amount,
    amountLabel: amountLabel ?? this.amountLabel,
    amountWithTax: amountWithTax ?? this.amountWithTax,
    amountWithTaxLabel: amountWithTaxLabel ?? this.amountWithTaxLabel,
    localDate: localDate ?? this.localDate,
    localStartTime: localStartTime ?? this.localStartTime,
    localEndTime: localEndTime ?? this.localEndTime,
    hourLabel: hourLabel ?? this.hourLabel,
    periodLabel: periodLabel ?? this.periodLabel,
    labelLanguage: labelLanguage ?? this.labelLanguage,
    cheapest: cheapest ?? this.cheapest,
  );
  PowerbillEntity copyWithCompanion(PowerbillsCompanion data) {
    return PowerbillEntity(
      id: data.id.present ? data.id.value : this.id,
      sourceCode: data.sourceCode.present
          ? data.sourceCode.value
          : this.sourceCode,
      startsAt: data.startsAt.present ? data.startsAt.value : this.startsAt,
      endsAt: data.endsAt.present ? data.endsAt.value : this.endsAt,
      amount: data.amount.present ? data.amount.value : this.amount,
      amountLabel: data.amountLabel.present
          ? data.amountLabel.value
          : this.amountLabel,
      amountWithTax: data.amountWithTax.present
          ? data.amountWithTax.value
          : this.amountWithTax,
      amountWithTaxLabel: data.amountWithTaxLabel.present
          ? data.amountWithTaxLabel.value
          : this.amountWithTaxLabel,
      localDate: data.localDate.present ? data.localDate.value : this.localDate,
      localStartTime: data.localStartTime.present
          ? data.localStartTime.value
          : this.localStartTime,
      localEndTime: data.localEndTime.present
          ? data.localEndTime.value
          : this.localEndTime,
      hourLabel: data.hourLabel.present ? data.hourLabel.value : this.hourLabel,
      periodLabel: data.periodLabel.present
          ? data.periodLabel.value
          : this.periodLabel,
      labelLanguage: data.labelLanguage.present
          ? data.labelLanguage.value
          : this.labelLanguage,
      cheapest: data.cheapest.present ? data.cheapest.value : this.cheapest,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PowerbillEntity(')
          ..write('id: $id, ')
          ..write('sourceCode: $sourceCode, ')
          ..write('startsAt: $startsAt, ')
          ..write('endsAt: $endsAt, ')
          ..write('amount: $amount, ')
          ..write('amountLabel: $amountLabel, ')
          ..write('amountWithTax: $amountWithTax, ')
          ..write('amountWithTaxLabel: $amountWithTaxLabel, ')
          ..write('localDate: $localDate, ')
          ..write('localStartTime: $localStartTime, ')
          ..write('localEndTime: $localEndTime, ')
          ..write('hourLabel: $hourLabel, ')
          ..write('periodLabel: $periodLabel, ')
          ..write('labelLanguage: $labelLanguage, ')
          ..write('cheapest: $cheapest')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sourceCode,
    startsAt,
    endsAt,
    amount,
    amountLabel,
    amountWithTax,
    amountWithTaxLabel,
    localDate,
    localStartTime,
    localEndTime,
    hourLabel,
    periodLabel,
    labelLanguage,
    cheapest,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PowerbillEntity &&
          other.id == this.id &&
          other.sourceCode == this.sourceCode &&
          other.startsAt == this.startsAt &&
          other.endsAt == this.endsAt &&
          other.amount == this.amount &&
          other.amountLabel == this.amountLabel &&
          other.amountWithTax == this.amountWithTax &&
          other.amountWithTaxLabel == this.amountWithTaxLabel &&
          other.localDate == this.localDate &&
          other.localStartTime == this.localStartTime &&
          other.localEndTime == this.localEndTime &&
          other.hourLabel == this.hourLabel &&
          other.periodLabel == this.periodLabel &&
          other.labelLanguage == this.labelLanguage &&
          other.cheapest == this.cheapest);
}

class PowerbillsCompanion extends UpdateCompanion<PowerbillEntity> {
  final Value<int> id;
  final Value<String> sourceCode;
  final Value<DateTime> startsAt;
  final Value<DateTime> endsAt;
  final Value<String> amount;
  final Value<String> amountLabel;
  final Value<String> amountWithTax;
  final Value<String> amountWithTaxLabel;
  final Value<String> localDate;
  final Value<String> localStartTime;
  final Value<String> localEndTime;
  final Value<String> hourLabel;
  final Value<String> periodLabel;
  final Value<String> labelLanguage;
  final Value<bool> cheapest;
  const PowerbillsCompanion({
    this.id = const Value.absent(),
    this.sourceCode = const Value.absent(),
    this.startsAt = const Value.absent(),
    this.endsAt = const Value.absent(),
    this.amount = const Value.absent(),
    this.amountLabel = const Value.absent(),
    this.amountWithTax = const Value.absent(),
    this.amountWithTaxLabel = const Value.absent(),
    this.localDate = const Value.absent(),
    this.localStartTime = const Value.absent(),
    this.localEndTime = const Value.absent(),
    this.hourLabel = const Value.absent(),
    this.periodLabel = const Value.absent(),
    this.labelLanguage = const Value.absent(),
    this.cheapest = const Value.absent(),
  });
  PowerbillsCompanion.insert({
    this.id = const Value.absent(),
    required String sourceCode,
    required DateTime startsAt,
    required DateTime endsAt,
    required String amount,
    this.amountLabel = const Value.absent(),
    this.amountWithTax = const Value.absent(),
    this.amountWithTaxLabel = const Value.absent(),
    required String localDate,
    this.localStartTime = const Value.absent(),
    this.localEndTime = const Value.absent(),
    this.hourLabel = const Value.absent(),
    this.periodLabel = const Value.absent(),
    this.labelLanguage = const Value.absent(),
    this.cheapest = const Value.absent(),
  }) : sourceCode = Value(sourceCode),
       startsAt = Value(startsAt),
       endsAt = Value(endsAt),
       amount = Value(amount),
       localDate = Value(localDate);
  static Insertable<PowerbillEntity> custom({
    Expression<int>? id,
    Expression<String>? sourceCode,
    Expression<int>? startsAt,
    Expression<int>? endsAt,
    Expression<String>? amount,
    Expression<String>? amountLabel,
    Expression<String>? amountWithTax,
    Expression<String>? amountWithTaxLabel,
    Expression<String>? localDate,
    Expression<String>? localStartTime,
    Expression<String>? localEndTime,
    Expression<String>? hourLabel,
    Expression<String>? periodLabel,
    Expression<String>? labelLanguage,
    Expression<bool>? cheapest,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sourceCode != null) 'source_code': sourceCode,
      if (startsAt != null) 'starts_at': startsAt,
      if (endsAt != null) 'ends_at': endsAt,
      if (amount != null) 'amount': amount,
      if (amountLabel != null) 'amount_label': amountLabel,
      if (amountWithTax != null) 'amount_with_tax': amountWithTax,
      if (amountWithTaxLabel != null)
        'amount_with_tax_label': amountWithTaxLabel,
      if (localDate != null) 'local_date': localDate,
      if (localStartTime != null) 'local_start_time': localStartTime,
      if (localEndTime != null) 'local_end_time': localEndTime,
      if (hourLabel != null) 'hour_label': hourLabel,
      if (periodLabel != null) 'period_label': periodLabel,
      if (labelLanguage != null) 'label_language': labelLanguage,
      if (cheapest != null) 'cheapest': cheapest,
    });
  }

  PowerbillsCompanion copyWith({
    Value<int>? id,
    Value<String>? sourceCode,
    Value<DateTime>? startsAt,
    Value<DateTime>? endsAt,
    Value<String>? amount,
    Value<String>? amountLabel,
    Value<String>? amountWithTax,
    Value<String>? amountWithTaxLabel,
    Value<String>? localDate,
    Value<String>? localStartTime,
    Value<String>? localEndTime,
    Value<String>? hourLabel,
    Value<String>? periodLabel,
    Value<String>? labelLanguage,
    Value<bool>? cheapest,
  }) {
    return PowerbillsCompanion(
      id: id ?? this.id,
      sourceCode: sourceCode ?? this.sourceCode,
      startsAt: startsAt ?? this.startsAt,
      endsAt: endsAt ?? this.endsAt,
      amount: amount ?? this.amount,
      amountLabel: amountLabel ?? this.amountLabel,
      amountWithTax: amountWithTax ?? this.amountWithTax,
      amountWithTaxLabel: amountWithTaxLabel ?? this.amountWithTaxLabel,
      localDate: localDate ?? this.localDate,
      localStartTime: localStartTime ?? this.localStartTime,
      localEndTime: localEndTime ?? this.localEndTime,
      hourLabel: hourLabel ?? this.hourLabel,
      periodLabel: periodLabel ?? this.periodLabel,
      labelLanguage: labelLanguage ?? this.labelLanguage,
      cheapest: cheapest ?? this.cheapest,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sourceCode.present) {
      map['source_code'] = Variable<String>(sourceCode.value);
    }
    if (startsAt.present) {
      map['starts_at'] = Variable<int>(
        $PowerbillsTable.$converterstartsAt.toSql(startsAt.value),
      );
    }
    if (endsAt.present) {
      map['ends_at'] = Variable<int>(
        $PowerbillsTable.$converterendsAt.toSql(endsAt.value),
      );
    }
    if (amount.present) {
      map['amount'] = Variable<String>(amount.value);
    }
    if (amountLabel.present) {
      map['amount_label'] = Variable<String>(amountLabel.value);
    }
    if (amountWithTax.present) {
      map['amount_with_tax'] = Variable<String>(amountWithTax.value);
    }
    if (amountWithTaxLabel.present) {
      map['amount_with_tax_label'] = Variable<String>(amountWithTaxLabel.value);
    }
    if (localDate.present) {
      map['local_date'] = Variable<String>(localDate.value);
    }
    if (localStartTime.present) {
      map['local_start_time'] = Variable<String>(localStartTime.value);
    }
    if (localEndTime.present) {
      map['local_end_time'] = Variable<String>(localEndTime.value);
    }
    if (hourLabel.present) {
      map['hour_label'] = Variable<String>(hourLabel.value);
    }
    if (periodLabel.present) {
      map['period_label'] = Variable<String>(periodLabel.value);
    }
    if (labelLanguage.present) {
      map['label_language'] = Variable<String>(labelLanguage.value);
    }
    if (cheapest.present) {
      map['cheapest'] = Variable<bool>(cheapest.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PowerbillsCompanion(')
          ..write('id: $id, ')
          ..write('sourceCode: $sourceCode, ')
          ..write('startsAt: $startsAt, ')
          ..write('endsAt: $endsAt, ')
          ..write('amount: $amount, ')
          ..write('amountLabel: $amountLabel, ')
          ..write('amountWithTax: $amountWithTax, ')
          ..write('amountWithTaxLabel: $amountWithTaxLabel, ')
          ..write('localDate: $localDate, ')
          ..write('localStartTime: $localStartTime, ')
          ..write('localEndTime: $localEndTime, ')
          ..write('hourLabel: $hourLabel, ')
          ..write('periodLabel: $periodLabel, ')
          ..write('labelLanguage: $labelLanguage, ')
          ..write('cheapest: $cheapest')
          ..write(')'))
        .toString();
  }
}

class $DailyPriceStatsTable extends DailyPriceStats
    with TableInfo<$DailyPriceStatsTable, PriceStatsEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyPriceStatsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sourceCodeMeta = const VerificationMeta(
    'sourceCode',
  );
  @override
  late final GeneratedColumn<String> sourceCode = GeneratedColumn<String>(
    'source_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES price_sources (code) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _localDateMeta = const VerificationMeta(
    'localDate',
  );
  @override
  late final GeneratedColumn<String> localDate = GeneratedColumn<String>(
    'local_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intervalCountMeta = const VerificationMeta(
    'intervalCount',
  );
  @override
  late final GeneratedColumn<int> intervalCount = GeneratedColumn<int>(
    'interval_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _minAmountMeta = const VerificationMeta(
    'minAmount',
  );
  @override
  late final GeneratedColumn<String> minAmount = GeneratedColumn<String>(
    'min_amount',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maxAmountMeta = const VerificationMeta(
    'maxAmount',
  );
  @override
  late final GeneratedColumn<String> maxAmount = GeneratedColumn<String>(
    'max_amount',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _averageAmountMeta = const VerificationMeta(
    'averageAmount',
  );
  @override
  late final GeneratedColumn<String> averageAmount = GeneratedColumn<String>(
    'average_amount',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fetchedAtMillisMeta = const VerificationMeta(
    'fetchedAtMillis',
  );
  @override
  late final GeneratedColumn<int> fetchedAtMillis = GeneratedColumn<int>(
    'fetched_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    sourceCode,
    localDate,
    intervalCount,
    minAmount,
    maxAmount,
    averageAmount,
    fetchedAtMillis,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'price_stats';
  @override
  VerificationContext validateIntegrity(
    Insertable<PriceStatsEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('source_code')) {
      context.handle(
        _sourceCodeMeta,
        sourceCode.isAcceptableOrUnknown(data['source_code']!, _sourceCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceCodeMeta);
    }
    if (data.containsKey('local_date')) {
      context.handle(
        _localDateMeta,
        localDate.isAcceptableOrUnknown(data['local_date']!, _localDateMeta),
      );
    } else if (isInserting) {
      context.missing(_localDateMeta);
    }
    if (data.containsKey('interval_count')) {
      context.handle(
        _intervalCountMeta,
        intervalCount.isAcceptableOrUnknown(
          data['interval_count']!,
          _intervalCountMeta,
        ),
      );
    }
    if (data.containsKey('min_amount')) {
      context.handle(
        _minAmountMeta,
        minAmount.isAcceptableOrUnknown(data['min_amount']!, _minAmountMeta),
      );
    }
    if (data.containsKey('max_amount')) {
      context.handle(
        _maxAmountMeta,
        maxAmount.isAcceptableOrUnknown(data['max_amount']!, _maxAmountMeta),
      );
    }
    if (data.containsKey('average_amount')) {
      context.handle(
        _averageAmountMeta,
        averageAmount.isAcceptableOrUnknown(
          data['average_amount']!,
          _averageAmountMeta,
        ),
      );
    }
    if (data.containsKey('fetched_at_millis')) {
      context.handle(
        _fetchedAtMillisMeta,
        fetchedAtMillis.isAcceptableOrUnknown(
          data['fetched_at_millis']!,
          _fetchedAtMillisMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sourceCode, localDate};
  @override
  PriceStatsEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PriceStatsEntity(
      sourceCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_code'],
      )!,
      localDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date'],
      )!,
      intervalCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_count'],
      )!,
      minAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}min_amount'],
      ),
      maxAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}max_amount'],
      ),
      averageAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}average_amount'],
      ),
      fetchedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fetched_at_millis'],
      )!,
    );
  }

  @override
  $DailyPriceStatsTable createAlias(String alias) {
    return $DailyPriceStatsTable(attachedDatabase, alias);
  }
}

class PriceStatsEntity extends DataClass
    implements Insertable<PriceStatsEntity> {
  /// The series these aggregates describe.
  final String sourceCode;

  /// The day, as a plain `yyyy-MM-dd` string.
  final String localDate;

  /// How many intervals were published.
  ///
  /// 24 for hourly, 96 for the 15-minute wholesale series, and 23 or 25 on the
  /// two Spanish DST days. Never assume a value.
  final int intervalCount;

  /// Cheapest interval of the day as an exact decimal string, or NULL when
  /// nothing was published. Can be negative.
  final String? minAmount;

  /// Dearest interval of the day, or NULL when nothing was published.
  final String? maxAmount;

  /// Time-weighted mean, or NULL when nothing was published.
  ///
  /// Time-weighted matters: a 15-minute series averaged row-by-row would give
  /// the wrong number for a partially published day, which is why this is
  /// taken from the backend rather than recomputed from cached rows.
  final String? averageAmount;

  /// When this row was last refreshed from the API.
  final int fetchedAtMillis;
  const PriceStatsEntity({
    required this.sourceCode,
    required this.localDate,
    required this.intervalCount,
    this.minAmount,
    this.maxAmount,
    this.averageAmount,
    required this.fetchedAtMillis,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['source_code'] = Variable<String>(sourceCode);
    map['local_date'] = Variable<String>(localDate);
    map['interval_count'] = Variable<int>(intervalCount);
    if (!nullToAbsent || minAmount != null) {
      map['min_amount'] = Variable<String>(minAmount);
    }
    if (!nullToAbsent || maxAmount != null) {
      map['max_amount'] = Variable<String>(maxAmount);
    }
    if (!nullToAbsent || averageAmount != null) {
      map['average_amount'] = Variable<String>(averageAmount);
    }
    map['fetched_at_millis'] = Variable<int>(fetchedAtMillis);
    return map;
  }

  DailyPriceStatsCompanion toCompanion(bool nullToAbsent) {
    return DailyPriceStatsCompanion(
      sourceCode: Value(sourceCode),
      localDate: Value(localDate),
      intervalCount: Value(intervalCount),
      minAmount: minAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(minAmount),
      maxAmount: maxAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(maxAmount),
      averageAmount: averageAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(averageAmount),
      fetchedAtMillis: Value(fetchedAtMillis),
    );
  }

  factory PriceStatsEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PriceStatsEntity(
      sourceCode: serializer.fromJson<String>(json['sourceCode']),
      localDate: serializer.fromJson<String>(json['localDate']),
      intervalCount: serializer.fromJson<int>(json['intervalCount']),
      minAmount: serializer.fromJson<String?>(json['minAmount']),
      maxAmount: serializer.fromJson<String?>(json['maxAmount']),
      averageAmount: serializer.fromJson<String?>(json['averageAmount']),
      fetchedAtMillis: serializer.fromJson<int>(json['fetchedAtMillis']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sourceCode': serializer.toJson<String>(sourceCode),
      'localDate': serializer.toJson<String>(localDate),
      'intervalCount': serializer.toJson<int>(intervalCount),
      'minAmount': serializer.toJson<String?>(minAmount),
      'maxAmount': serializer.toJson<String?>(maxAmount),
      'averageAmount': serializer.toJson<String?>(averageAmount),
      'fetchedAtMillis': serializer.toJson<int>(fetchedAtMillis),
    };
  }

  PriceStatsEntity copyWith({
    String? sourceCode,
    String? localDate,
    int? intervalCount,
    Value<String?> minAmount = const Value.absent(),
    Value<String?> maxAmount = const Value.absent(),
    Value<String?> averageAmount = const Value.absent(),
    int? fetchedAtMillis,
  }) => PriceStatsEntity(
    sourceCode: sourceCode ?? this.sourceCode,
    localDate: localDate ?? this.localDate,
    intervalCount: intervalCount ?? this.intervalCount,
    minAmount: minAmount.present ? minAmount.value : this.minAmount,
    maxAmount: maxAmount.present ? maxAmount.value : this.maxAmount,
    averageAmount: averageAmount.present
        ? averageAmount.value
        : this.averageAmount,
    fetchedAtMillis: fetchedAtMillis ?? this.fetchedAtMillis,
  );
  PriceStatsEntity copyWithCompanion(DailyPriceStatsCompanion data) {
    return PriceStatsEntity(
      sourceCode: data.sourceCode.present
          ? data.sourceCode.value
          : this.sourceCode,
      localDate: data.localDate.present ? data.localDate.value : this.localDate,
      intervalCount: data.intervalCount.present
          ? data.intervalCount.value
          : this.intervalCount,
      minAmount: data.minAmount.present ? data.minAmount.value : this.minAmount,
      maxAmount: data.maxAmount.present ? data.maxAmount.value : this.maxAmount,
      averageAmount: data.averageAmount.present
          ? data.averageAmount.value
          : this.averageAmount,
      fetchedAtMillis: data.fetchedAtMillis.present
          ? data.fetchedAtMillis.value
          : this.fetchedAtMillis,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PriceStatsEntity(')
          ..write('sourceCode: $sourceCode, ')
          ..write('localDate: $localDate, ')
          ..write('intervalCount: $intervalCount, ')
          ..write('minAmount: $minAmount, ')
          ..write('maxAmount: $maxAmount, ')
          ..write('averageAmount: $averageAmount, ')
          ..write('fetchedAtMillis: $fetchedAtMillis')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    sourceCode,
    localDate,
    intervalCount,
    minAmount,
    maxAmount,
    averageAmount,
    fetchedAtMillis,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PriceStatsEntity &&
          other.sourceCode == this.sourceCode &&
          other.localDate == this.localDate &&
          other.intervalCount == this.intervalCount &&
          other.minAmount == this.minAmount &&
          other.maxAmount == this.maxAmount &&
          other.averageAmount == this.averageAmount &&
          other.fetchedAtMillis == this.fetchedAtMillis);
}

class DailyPriceStatsCompanion extends UpdateCompanion<PriceStatsEntity> {
  final Value<String> sourceCode;
  final Value<String> localDate;
  final Value<int> intervalCount;
  final Value<String?> minAmount;
  final Value<String?> maxAmount;
  final Value<String?> averageAmount;
  final Value<int> fetchedAtMillis;
  final Value<int> rowid;
  const DailyPriceStatsCompanion({
    this.sourceCode = const Value.absent(),
    this.localDate = const Value.absent(),
    this.intervalCount = const Value.absent(),
    this.minAmount = const Value.absent(),
    this.maxAmount = const Value.absent(),
    this.averageAmount = const Value.absent(),
    this.fetchedAtMillis = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DailyPriceStatsCompanion.insert({
    required String sourceCode,
    required String localDate,
    this.intervalCount = const Value.absent(),
    this.minAmount = const Value.absent(),
    this.maxAmount = const Value.absent(),
    this.averageAmount = const Value.absent(),
    this.fetchedAtMillis = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : sourceCode = Value(sourceCode),
       localDate = Value(localDate);
  static Insertable<PriceStatsEntity> custom({
    Expression<String>? sourceCode,
    Expression<String>? localDate,
    Expression<int>? intervalCount,
    Expression<String>? minAmount,
    Expression<String>? maxAmount,
    Expression<String>? averageAmount,
    Expression<int>? fetchedAtMillis,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (sourceCode != null) 'source_code': sourceCode,
      if (localDate != null) 'local_date': localDate,
      if (intervalCount != null) 'interval_count': intervalCount,
      if (minAmount != null) 'min_amount': minAmount,
      if (maxAmount != null) 'max_amount': maxAmount,
      if (averageAmount != null) 'average_amount': averageAmount,
      if (fetchedAtMillis != null) 'fetched_at_millis': fetchedAtMillis,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DailyPriceStatsCompanion copyWith({
    Value<String>? sourceCode,
    Value<String>? localDate,
    Value<int>? intervalCount,
    Value<String?>? minAmount,
    Value<String?>? maxAmount,
    Value<String?>? averageAmount,
    Value<int>? fetchedAtMillis,
    Value<int>? rowid,
  }) {
    return DailyPriceStatsCompanion(
      sourceCode: sourceCode ?? this.sourceCode,
      localDate: localDate ?? this.localDate,
      intervalCount: intervalCount ?? this.intervalCount,
      minAmount: minAmount ?? this.minAmount,
      maxAmount: maxAmount ?? this.maxAmount,
      averageAmount: averageAmount ?? this.averageAmount,
      fetchedAtMillis: fetchedAtMillis ?? this.fetchedAtMillis,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sourceCode.present) {
      map['source_code'] = Variable<String>(sourceCode.value);
    }
    if (localDate.present) {
      map['local_date'] = Variable<String>(localDate.value);
    }
    if (intervalCount.present) {
      map['interval_count'] = Variable<int>(intervalCount.value);
    }
    if (minAmount.present) {
      map['min_amount'] = Variable<String>(minAmount.value);
    }
    if (maxAmount.present) {
      map['max_amount'] = Variable<String>(maxAmount.value);
    }
    if (averageAmount.present) {
      map['average_amount'] = Variable<String>(averageAmount.value);
    }
    if (fetchedAtMillis.present) {
      map['fetched_at_millis'] = Variable<int>(fetchedAtMillis.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyPriceStatsCompanion(')
          ..write('sourceCode: $sourceCode, ')
          ..write('localDate: $localDate, ')
          ..write('intervalCount: $intervalCount, ')
          ..write('minAmount: $minAmount, ')
          ..write('maxAmount: $maxAmount, ')
          ..write('averageAmount: $averageAmount, ')
          ..write('fetchedAtMillis: $fetchedAtMillis, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SubscriptionsTable extends Subscriptions
    with TableInfo<$SubscriptionsTable, SubscriptionEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubscriptionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _deviceTokenMeta = const VerificationMeta(
    'deviceToken',
  );
  @override
  late final GeneratedColumn<String> deviceToken = GeneratedColumn<String>(
    'device_token',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncedAtMillisMeta = const VerificationMeta(
    'syncedAtMillis',
  );
  @override
  late final GeneratedColumn<int> syncedAtMillis = GeneratedColumn<int>(
    'synced_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [deviceToken, syncedAtMillis];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subscriptions';
  @override
  VerificationContext validateIntegrity(
    Insertable<SubscriptionEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('device_token')) {
      context.handle(
        _deviceTokenMeta,
        deviceToken.isAcceptableOrUnknown(
          data['device_token']!,
          _deviceTokenMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_deviceTokenMeta);
    }
    if (data.containsKey('synced_at_millis')) {
      context.handle(
        _syncedAtMillisMeta,
        syncedAtMillis.isAcceptableOrUnknown(
          data['synced_at_millis']!,
          _syncedAtMillisMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {deviceToken};
  @override
  SubscriptionEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SubscriptionEntity(
      deviceToken: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_token'],
      )!,
      syncedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}synced_at_millis'],
      )!,
    );
  }

  @override
  $SubscriptionsTable createAlias(String alias) {
    return $SubscriptionsTable(attachedDatabase, alias);
  }
}

class SubscriptionEntity extends DataClass
    implements Insertable<SubscriptionEntity> {
  /// The OneSignal id identifying this device.
  final String deviceToken;

  /// When this row was last reconciled with the backend.
  final int syncedAtMillis;
  const SubscriptionEntity({
    required this.deviceToken,
    required this.syncedAtMillis,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['device_token'] = Variable<String>(deviceToken);
    map['synced_at_millis'] = Variable<int>(syncedAtMillis);
    return map;
  }

  SubscriptionsCompanion toCompanion(bool nullToAbsent) {
    return SubscriptionsCompanion(
      deviceToken: Value(deviceToken),
      syncedAtMillis: Value(syncedAtMillis),
    );
  }

  factory SubscriptionEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SubscriptionEntity(
      deviceToken: serializer.fromJson<String>(json['deviceToken']),
      syncedAtMillis: serializer.fromJson<int>(json['syncedAtMillis']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'deviceToken': serializer.toJson<String>(deviceToken),
      'syncedAtMillis': serializer.toJson<int>(syncedAtMillis),
    };
  }

  SubscriptionEntity copyWith({String? deviceToken, int? syncedAtMillis}) =>
      SubscriptionEntity(
        deviceToken: deviceToken ?? this.deviceToken,
        syncedAtMillis: syncedAtMillis ?? this.syncedAtMillis,
      );
  SubscriptionEntity copyWithCompanion(SubscriptionsCompanion data) {
    return SubscriptionEntity(
      deviceToken: data.deviceToken.present
          ? data.deviceToken.value
          : this.deviceToken,
      syncedAtMillis: data.syncedAtMillis.present
          ? data.syncedAtMillis.value
          : this.syncedAtMillis,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionEntity(')
          ..write('deviceToken: $deviceToken, ')
          ..write('syncedAtMillis: $syncedAtMillis')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(deviceToken, syncedAtMillis);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubscriptionEntity &&
          other.deviceToken == this.deviceToken &&
          other.syncedAtMillis == this.syncedAtMillis);
}

class SubscriptionsCompanion extends UpdateCompanion<SubscriptionEntity> {
  final Value<String> deviceToken;
  final Value<int> syncedAtMillis;
  final Value<int> rowid;
  const SubscriptionsCompanion({
    this.deviceToken = const Value.absent(),
    this.syncedAtMillis = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SubscriptionsCompanion.insert({
    required String deviceToken,
    this.syncedAtMillis = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : deviceToken = Value(deviceToken);
  static Insertable<SubscriptionEntity> custom({
    Expression<String>? deviceToken,
    Expression<int>? syncedAtMillis,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (deviceToken != null) 'device_token': deviceToken,
      if (syncedAtMillis != null) 'synced_at_millis': syncedAtMillis,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SubscriptionsCompanion copyWith({
    Value<String>? deviceToken,
    Value<int>? syncedAtMillis,
    Value<int>? rowid,
  }) {
    return SubscriptionsCompanion(
      deviceToken: deviceToken ?? this.deviceToken,
      syncedAtMillis: syncedAtMillis ?? this.syncedAtMillis,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (deviceToken.present) {
      map['device_token'] = Variable<String>(deviceToken.value);
    }
    if (syncedAtMillis.present) {
      map['synced_at_millis'] = Variable<int>(syncedAtMillis.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionsCompanion(')
          ..write('deviceToken: $deviceToken, ')
          ..write('syncedAtMillis: $syncedAtMillis, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SubscriptionTopicsTable extends SubscriptionTopics
    with TableInfo<$SubscriptionTopicsTable, SubscriptionTopicEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubscriptionTopicsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _deviceTokenMeta = const VerificationMeta(
    'deviceToken',
  );
  @override
  late final GeneratedColumn<String> deviceToken = GeneratedColumn<String>(
    'device_token',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES subscriptions (device_token) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _topicMeta = const VerificationMeta('topic');
  @override
  late final GeneratedColumn<String> topic = GeneratedColumn<String>(
    'topic',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [deviceToken, topic];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subscription_topics';
  @override
  VerificationContext validateIntegrity(
    Insertable<SubscriptionTopicEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('device_token')) {
      context.handle(
        _deviceTokenMeta,
        deviceToken.isAcceptableOrUnknown(
          data['device_token']!,
          _deviceTokenMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_deviceTokenMeta);
    }
    if (data.containsKey('topic')) {
      context.handle(
        _topicMeta,
        topic.isAcceptableOrUnknown(data['topic']!, _topicMeta),
      );
    } else if (isInserting) {
      context.missing(_topicMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {deviceToken, topic};
  @override
  SubscriptionTopicEntity map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SubscriptionTopicEntity(
      deviceToken: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_token'],
      )!,
      topic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}topic'],
      )!,
    );
  }

  @override
  $SubscriptionTopicsTable createAlias(String alias) {
    return $SubscriptionTopicsTable(attachedDatabase, alias);
  }
}

class SubscriptionTopicEntity extends DataClass
    implements Insertable<SubscriptionTopicEntity> {
  /// The device this topic belongs to.
  final String deviceToken;

  /// The wire name of the topic, e.g. `lowest_fare` or `above_avg`.
  ///
  /// Stored as the wire string rather than an enum index so a topic this build
  /// does not know about round-trips instead of corrupting into a neighbour.
  final String topic;
  const SubscriptionTopicEntity({
    required this.deviceToken,
    required this.topic,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['device_token'] = Variable<String>(deviceToken);
    map['topic'] = Variable<String>(topic);
    return map;
  }

  SubscriptionTopicsCompanion toCompanion(bool nullToAbsent) {
    return SubscriptionTopicsCompanion(
      deviceToken: Value(deviceToken),
      topic: Value(topic),
    );
  }

  factory SubscriptionTopicEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SubscriptionTopicEntity(
      deviceToken: serializer.fromJson<String>(json['deviceToken']),
      topic: serializer.fromJson<String>(json['topic']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'deviceToken': serializer.toJson<String>(deviceToken),
      'topic': serializer.toJson<String>(topic),
    };
  }

  SubscriptionTopicEntity copyWith({String? deviceToken, String? topic}) =>
      SubscriptionTopicEntity(
        deviceToken: deviceToken ?? this.deviceToken,
        topic: topic ?? this.topic,
      );
  SubscriptionTopicEntity copyWithCompanion(SubscriptionTopicsCompanion data) {
    return SubscriptionTopicEntity(
      deviceToken: data.deviceToken.present
          ? data.deviceToken.value
          : this.deviceToken,
      topic: data.topic.present ? data.topic.value : this.topic,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionTopicEntity(')
          ..write('deviceToken: $deviceToken, ')
          ..write('topic: $topic')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(deviceToken, topic);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubscriptionTopicEntity &&
          other.deviceToken == this.deviceToken &&
          other.topic == this.topic);
}

class SubscriptionTopicsCompanion
    extends UpdateCompanion<SubscriptionTopicEntity> {
  final Value<String> deviceToken;
  final Value<String> topic;
  final Value<int> rowid;
  const SubscriptionTopicsCompanion({
    this.deviceToken = const Value.absent(),
    this.topic = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SubscriptionTopicsCompanion.insert({
    required String deviceToken,
    required String topic,
    this.rowid = const Value.absent(),
  }) : deviceToken = Value(deviceToken),
       topic = Value(topic);
  static Insertable<SubscriptionTopicEntity> custom({
    Expression<String>? deviceToken,
    Expression<String>? topic,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (deviceToken != null) 'device_token': deviceToken,
      if (topic != null) 'topic': topic,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SubscriptionTopicsCompanion copyWith({
    Value<String>? deviceToken,
    Value<String>? topic,
    Value<int>? rowid,
  }) {
    return SubscriptionTopicsCompanion(
      deviceToken: deviceToken ?? this.deviceToken,
      topic: topic ?? this.topic,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (deviceToken.present) {
      map['device_token'] = Variable<String>(deviceToken.value);
    }
    if (topic.present) {
      map['topic'] = Variable<String>(topic.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionTopicsCompanion(')
          ..write('deviceToken: $deviceToken, ')
          ..write('topic: $topic, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$PowerbillDatabase extends GeneratedDatabase {
  _$PowerbillDatabase(QueryExecutor e) : super(e);
  $PowerbillDatabaseManager get managers => $PowerbillDatabaseManager(this);
  late final $PriceSourcesTable priceSources = $PriceSourcesTable(this);
  late final $PowerbillsTable powerbills = $PowerbillsTable(this);
  late final $DailyPriceStatsTable dailyPriceStats = $DailyPriceStatsTable(
    this,
  );
  late final $SubscriptionsTable subscriptions = $SubscriptionsTable(this);
  late final $SubscriptionTopicsTable subscriptionTopics =
      $SubscriptionTopicsTable(this);
  late final Index idxPowerbillsSourceDay = Index(
    'idx_powerbills_source_day',
    'CREATE INDEX idx_powerbills_source_day ON powerbills (source_code, local_date)',
  );
  late final Index idxPowerbillsStartsAt = Index(
    'idx_powerbills_starts_at',
    'CREATE INDEX idx_powerbills_starts_at ON powerbills (starts_at)',
  );
  late final Index idxPowerbillsCheapest = Index(
    'idx_powerbills_cheapest',
    'CREATE INDEX idx_powerbills_cheapest ON powerbills (cheapest)',
  );
  late final PowerbillDao powerbillDao = PowerbillDao(
    this as PowerbillDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    priceSources,
    powerbills,
    dailyPriceStats,
    subscriptions,
    subscriptionTopics,
    idxPowerbillsSourceDay,
    idxPowerbillsStartsAt,
    idxPowerbillsCheapest,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'price_sources',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('powerbills', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'price_sources',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('price_stats', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'subscriptions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('subscription_topics', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$PriceSourcesTableCreateCompanionBuilder =
    PriceSourcesCompanion Function({
      required String code,
      Value<String> name,
      Value<String> kind,
      Value<String> unit,
      Value<bool> isDefault,
      Value<bool> isSelectable,
      Value<int> rowid,
    });
typedef $$PriceSourcesTableUpdateCompanionBuilder =
    PriceSourcesCompanion Function({
      Value<String> code,
      Value<String> name,
      Value<String> kind,
      Value<String> unit,
      Value<bool> isDefault,
      Value<bool> isSelectable,
      Value<int> rowid,
    });

final class $$PriceSourcesTableReferences
    extends
        BaseReferences<
          _$PowerbillDatabase,
          $PriceSourcesTable,
          PriceSourceEntity
        > {
  $$PriceSourcesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PowerbillsTable, List<PowerbillEntity>>
  _powerbillsRefsTable(_$PowerbillDatabase db) => MultiTypedResultKey.fromTable(
    db.powerbills,
    aliasName: 'price_sources__code__powerbills__source_code',
  );

  $$PowerbillsTableProcessedTableManager get powerbillsRefs {
    final manager = $$PowerbillsTableTableManager(
      $_db,
      $_db.powerbills,
    ).filter((f) => f.sourceCode.code.sqlEquals($_itemColumn<String>('code')!));

    final cache = $_typedResult.readTableOrNull(_powerbillsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DailyPriceStatsTable, List<PriceStatsEntity>>
  _dailyPriceStatsRefsTable(_$PowerbillDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.dailyPriceStats,
        aliasName: 'price_sources__code__price_stats__source_code',
      );

  $$DailyPriceStatsTableProcessedTableManager get dailyPriceStatsRefs {
    final manager = $$DailyPriceStatsTableTableManager(
      $_db,
      $_db.dailyPriceStats,
    ).filter((f) => f.sourceCode.code.sqlEquals($_itemColumn<String>('code')!));

    final cache = $_typedResult.readTableOrNull(
      _dailyPriceStatsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PriceSourcesTableFilterComposer
    extends Composer<_$PowerbillDatabase, $PriceSourcesTable> {
  $$PriceSourcesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSelectable => $composableBuilder(
    column: $table.isSelectable,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> powerbillsRefs(
    Expression<bool> Function($$PowerbillsTableFilterComposer f) f,
  ) {
    final $$PowerbillsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.code,
      referencedTable: $db.powerbills,
      getReferencedColumn: (t) => t.sourceCode,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PowerbillsTableFilterComposer(
            $db: $db,
            $table: $db.powerbills,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> dailyPriceStatsRefs(
    Expression<bool> Function($$DailyPriceStatsTableFilterComposer f) f,
  ) {
    final $$DailyPriceStatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.code,
      referencedTable: $db.dailyPriceStats,
      getReferencedColumn: (t) => t.sourceCode,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DailyPriceStatsTableFilterComposer(
            $db: $db,
            $table: $db.dailyPriceStats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PriceSourcesTableOrderingComposer
    extends Composer<_$PowerbillDatabase, $PriceSourcesTable> {
  $$PriceSourcesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSelectable => $composableBuilder(
    column: $table.isSelectable,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PriceSourcesTableAnnotationComposer
    extends Composer<_$PowerbillDatabase, $PriceSourcesTable> {
  $$PriceSourcesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<bool> get isDefault =>
      $composableBuilder(column: $table.isDefault, builder: (column) => column);

  GeneratedColumn<bool> get isSelectable => $composableBuilder(
    column: $table.isSelectable,
    builder: (column) => column,
  );

  Expression<T> powerbillsRefs<T extends Object>(
    Expression<T> Function($$PowerbillsTableAnnotationComposer a) f,
  ) {
    final $$PowerbillsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.code,
      referencedTable: $db.powerbills,
      getReferencedColumn: (t) => t.sourceCode,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PowerbillsTableAnnotationComposer(
            $db: $db,
            $table: $db.powerbills,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> dailyPriceStatsRefs<T extends Object>(
    Expression<T> Function($$DailyPriceStatsTableAnnotationComposer a) f,
  ) {
    final $$DailyPriceStatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.code,
      referencedTable: $db.dailyPriceStats,
      getReferencedColumn: (t) => t.sourceCode,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DailyPriceStatsTableAnnotationComposer(
            $db: $db,
            $table: $db.dailyPriceStats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PriceSourcesTableTableManager
    extends
        RootTableManager<
          _$PowerbillDatabase,
          $PriceSourcesTable,
          PriceSourceEntity,
          $$PriceSourcesTableFilterComposer,
          $$PriceSourcesTableOrderingComposer,
          $$PriceSourcesTableAnnotationComposer,
          $$PriceSourcesTableCreateCompanionBuilder,
          $$PriceSourcesTableUpdateCompanionBuilder,
          (PriceSourceEntity, $$PriceSourcesTableReferences),
          PriceSourceEntity,
          PrefetchHooks Function({
            bool powerbillsRefs,
            bool dailyPriceStatsRefs,
          })
        > {
  $$PriceSourcesTableTableManager(
    _$PowerbillDatabase db,
    $PriceSourcesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PriceSourcesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PriceSourcesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PriceSourcesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<bool> isDefault = const Value.absent(),
                Value<bool> isSelectable = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PriceSourcesCompanion(
                code: code,
                name: name,
                kind: kind,
                unit: unit,
                isDefault: isDefault,
                isSelectable: isSelectable,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String code,
                Value<String> name = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<bool> isDefault = const Value.absent(),
                Value<bool> isSelectable = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PriceSourcesCompanion.insert(
                code: code,
                name: name,
                kind: kind,
                unit: unit,
                isDefault: isDefault,
                isSelectable: isSelectable,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PriceSourcesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({powerbillsRefs = false, dailyPriceStatsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (powerbillsRefs) db.powerbills,
                    if (dailyPriceStatsRefs) db.dailyPriceStats,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (powerbillsRefs)
                        await $_getPrefetchedData<
                          PriceSourceEntity,
                          $PriceSourcesTable,
                          PowerbillEntity
                        >(
                          currentTable: table,
                          referencedTable: $$PriceSourcesTableReferences
                              ._powerbillsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PriceSourcesTableReferences(
                                db,
                                table,
                                p0,
                              ).powerbillsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sourceCode == item.code,
                              ),
                          typedResults: items,
                        ),
                      if (dailyPriceStatsRefs)
                        await $_getPrefetchedData<
                          PriceSourceEntity,
                          $PriceSourcesTable,
                          PriceStatsEntity
                        >(
                          currentTable: table,
                          referencedTable: $$PriceSourcesTableReferences
                              ._dailyPriceStatsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PriceSourcesTableReferences(
                                db,
                                table,
                                p0,
                              ).dailyPriceStatsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sourceCode == item.code,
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

typedef $$PriceSourcesTableProcessedTableManager =
    ProcessedTableManager<
      _$PowerbillDatabase,
      $PriceSourcesTable,
      PriceSourceEntity,
      $$PriceSourcesTableFilterComposer,
      $$PriceSourcesTableOrderingComposer,
      $$PriceSourcesTableAnnotationComposer,
      $$PriceSourcesTableCreateCompanionBuilder,
      $$PriceSourcesTableUpdateCompanionBuilder,
      (PriceSourceEntity, $$PriceSourcesTableReferences),
      PriceSourceEntity,
      PrefetchHooks Function({bool powerbillsRefs, bool dailyPriceStatsRefs})
    >;
typedef $$PowerbillsTableCreateCompanionBuilder =
    PowerbillsCompanion Function({
      Value<int> id,
      required String sourceCode,
      required DateTime startsAt,
      required DateTime endsAt,
      required String amount,
      Value<String> amountLabel,
      Value<String> amountWithTax,
      Value<String> amountWithTaxLabel,
      required String localDate,
      Value<String> localStartTime,
      Value<String> localEndTime,
      Value<String> hourLabel,
      Value<String> periodLabel,
      Value<String> labelLanguage,
      Value<bool> cheapest,
    });
typedef $$PowerbillsTableUpdateCompanionBuilder =
    PowerbillsCompanion Function({
      Value<int> id,
      Value<String> sourceCode,
      Value<DateTime> startsAt,
      Value<DateTime> endsAt,
      Value<String> amount,
      Value<String> amountLabel,
      Value<String> amountWithTax,
      Value<String> amountWithTaxLabel,
      Value<String> localDate,
      Value<String> localStartTime,
      Value<String> localEndTime,
      Value<String> hourLabel,
      Value<String> periodLabel,
      Value<String> labelLanguage,
      Value<bool> cheapest,
    });

final class $$PowerbillsTableReferences
    extends
        BaseReferences<_$PowerbillDatabase, $PowerbillsTable, PowerbillEntity> {
  $$PowerbillsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PriceSourcesTable _sourceCodeTable(_$PowerbillDatabase db) => db
      .priceSources
      .createAlias('powerbills__source_code__price_sources__code');

  $$PriceSourcesTableProcessedTableManager get sourceCode {
    final $_column = $_itemColumn<String>('source_code')!;

    final manager = $$PriceSourcesTableTableManager(
      $_db,
      $_db.priceSources,
    ).filter((f) => f.code.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceCodeTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PowerbillsTableFilterComposer
    extends Composer<_$PowerbillDatabase, $PowerbillsTable> {
  $$PowerbillsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get startsAt =>
      $composableBuilder(
        column: $table.startsAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get endsAt =>
      $composableBuilder(
        column: $table.endsAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get amountLabel => $composableBuilder(
    column: $table.amountLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get amountWithTax => $composableBuilder(
    column: $table.amountWithTax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get amountWithTaxLabel => $composableBuilder(
    column: $table.amountWithTaxLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localStartTime => $composableBuilder(
    column: $table.localStartTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localEndTime => $composableBuilder(
    column: $table.localEndTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hourLabel => $composableBuilder(
    column: $table.hourLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get periodLabel => $composableBuilder(
    column: $table.periodLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get labelLanguage => $composableBuilder(
    column: $table.labelLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get cheapest => $composableBuilder(
    column: $table.cheapest,
    builder: (column) => ColumnFilters(column),
  );

  $$PriceSourcesTableFilterComposer get sourceCode {
    final $$PriceSourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceCode,
      referencedTable: $db.priceSources,
      getReferencedColumn: (t) => t.code,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PriceSourcesTableFilterComposer(
            $db: $db,
            $table: $db.priceSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PowerbillsTableOrderingComposer
    extends Composer<_$PowerbillDatabase, $PowerbillsTable> {
  $$PowerbillsTableOrderingComposer({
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

  ColumnOrderings<int> get startsAt => $composableBuilder(
    column: $table.startsAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endsAt => $composableBuilder(
    column: $table.endsAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get amountLabel => $composableBuilder(
    column: $table.amountLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get amountWithTax => $composableBuilder(
    column: $table.amountWithTax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get amountWithTaxLabel => $composableBuilder(
    column: $table.amountWithTaxLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localStartTime => $composableBuilder(
    column: $table.localStartTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localEndTime => $composableBuilder(
    column: $table.localEndTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hourLabel => $composableBuilder(
    column: $table.hourLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get periodLabel => $composableBuilder(
    column: $table.periodLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get labelLanguage => $composableBuilder(
    column: $table.labelLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get cheapest => $composableBuilder(
    column: $table.cheapest,
    builder: (column) => ColumnOrderings(column),
  );

  $$PriceSourcesTableOrderingComposer get sourceCode {
    final $$PriceSourcesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceCode,
      referencedTable: $db.priceSources,
      getReferencedColumn: (t) => t.code,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PriceSourcesTableOrderingComposer(
            $db: $db,
            $table: $db.priceSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PowerbillsTableAnnotationComposer
    extends Composer<_$PowerbillDatabase, $PowerbillsTable> {
  $$PowerbillsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get startsAt =>
      $composableBuilder(column: $table.startsAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, int> get endsAt =>
      $composableBuilder(column: $table.endsAt, builder: (column) => column);

  GeneratedColumn<String> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get amountLabel => $composableBuilder(
    column: $table.amountLabel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get amountWithTax => $composableBuilder(
    column: $table.amountWithTax,
    builder: (column) => column,
  );

  GeneratedColumn<String> get amountWithTaxLabel => $composableBuilder(
    column: $table.amountWithTaxLabel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get localDate =>
      $composableBuilder(column: $table.localDate, builder: (column) => column);

  GeneratedColumn<String> get localStartTime => $composableBuilder(
    column: $table.localStartTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get localEndTime => $composableBuilder(
    column: $table.localEndTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get hourLabel =>
      $composableBuilder(column: $table.hourLabel, builder: (column) => column);

  GeneratedColumn<String> get periodLabel => $composableBuilder(
    column: $table.periodLabel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get labelLanguage => $composableBuilder(
    column: $table.labelLanguage,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get cheapest =>
      $composableBuilder(column: $table.cheapest, builder: (column) => column);

  $$PriceSourcesTableAnnotationComposer get sourceCode {
    final $$PriceSourcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceCode,
      referencedTable: $db.priceSources,
      getReferencedColumn: (t) => t.code,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PriceSourcesTableAnnotationComposer(
            $db: $db,
            $table: $db.priceSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PowerbillsTableTableManager
    extends
        RootTableManager<
          _$PowerbillDatabase,
          $PowerbillsTable,
          PowerbillEntity,
          $$PowerbillsTableFilterComposer,
          $$PowerbillsTableOrderingComposer,
          $$PowerbillsTableAnnotationComposer,
          $$PowerbillsTableCreateCompanionBuilder,
          $$PowerbillsTableUpdateCompanionBuilder,
          (PowerbillEntity, $$PowerbillsTableReferences),
          PowerbillEntity,
          PrefetchHooks Function({bool sourceCode})
        > {
  $$PowerbillsTableTableManager(_$PowerbillDatabase db, $PowerbillsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PowerbillsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PowerbillsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PowerbillsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> sourceCode = const Value.absent(),
                Value<DateTime> startsAt = const Value.absent(),
                Value<DateTime> endsAt = const Value.absent(),
                Value<String> amount = const Value.absent(),
                Value<String> amountLabel = const Value.absent(),
                Value<String> amountWithTax = const Value.absent(),
                Value<String> amountWithTaxLabel = const Value.absent(),
                Value<String> localDate = const Value.absent(),
                Value<String> localStartTime = const Value.absent(),
                Value<String> localEndTime = const Value.absent(),
                Value<String> hourLabel = const Value.absent(),
                Value<String> periodLabel = const Value.absent(),
                Value<String> labelLanguage = const Value.absent(),
                Value<bool> cheapest = const Value.absent(),
              }) => PowerbillsCompanion(
                id: id,
                sourceCode: sourceCode,
                startsAt: startsAt,
                endsAt: endsAt,
                amount: amount,
                amountLabel: amountLabel,
                amountWithTax: amountWithTax,
                amountWithTaxLabel: amountWithTaxLabel,
                localDate: localDate,
                localStartTime: localStartTime,
                localEndTime: localEndTime,
                hourLabel: hourLabel,
                periodLabel: periodLabel,
                labelLanguage: labelLanguage,
                cheapest: cheapest,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String sourceCode,
                required DateTime startsAt,
                required DateTime endsAt,
                required String amount,
                Value<String> amountLabel = const Value.absent(),
                Value<String> amountWithTax = const Value.absent(),
                Value<String> amountWithTaxLabel = const Value.absent(),
                required String localDate,
                Value<String> localStartTime = const Value.absent(),
                Value<String> localEndTime = const Value.absent(),
                Value<String> hourLabel = const Value.absent(),
                Value<String> periodLabel = const Value.absent(),
                Value<String> labelLanguage = const Value.absent(),
                Value<bool> cheapest = const Value.absent(),
              }) => PowerbillsCompanion.insert(
                id: id,
                sourceCode: sourceCode,
                startsAt: startsAt,
                endsAt: endsAt,
                amount: amount,
                amountLabel: amountLabel,
                amountWithTax: amountWithTax,
                amountWithTaxLabel: amountWithTaxLabel,
                localDate: localDate,
                localStartTime: localStartTime,
                localEndTime: localEndTime,
                hourLabel: hourLabel,
                periodLabel: periodLabel,
                labelLanguage: labelLanguage,
                cheapest: cheapest,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PowerbillsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sourceCode = false}) {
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
                    if (sourceCode) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sourceCode,
                                referencedTable: $$PowerbillsTableReferences
                                    ._sourceCodeTable(db),
                                referencedColumn: $$PowerbillsTableReferences
                                    ._sourceCodeTable(db)
                                    .code,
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

typedef $$PowerbillsTableProcessedTableManager =
    ProcessedTableManager<
      _$PowerbillDatabase,
      $PowerbillsTable,
      PowerbillEntity,
      $$PowerbillsTableFilterComposer,
      $$PowerbillsTableOrderingComposer,
      $$PowerbillsTableAnnotationComposer,
      $$PowerbillsTableCreateCompanionBuilder,
      $$PowerbillsTableUpdateCompanionBuilder,
      (PowerbillEntity, $$PowerbillsTableReferences),
      PowerbillEntity,
      PrefetchHooks Function({bool sourceCode})
    >;
typedef $$DailyPriceStatsTableCreateCompanionBuilder =
    DailyPriceStatsCompanion Function({
      required String sourceCode,
      required String localDate,
      Value<int> intervalCount,
      Value<String?> minAmount,
      Value<String?> maxAmount,
      Value<String?> averageAmount,
      Value<int> fetchedAtMillis,
      Value<int> rowid,
    });
typedef $$DailyPriceStatsTableUpdateCompanionBuilder =
    DailyPriceStatsCompanion Function({
      Value<String> sourceCode,
      Value<String> localDate,
      Value<int> intervalCount,
      Value<String?> minAmount,
      Value<String?> maxAmount,
      Value<String?> averageAmount,
      Value<int> fetchedAtMillis,
      Value<int> rowid,
    });

final class $$DailyPriceStatsTableReferences
    extends
        BaseReferences<
          _$PowerbillDatabase,
          $DailyPriceStatsTable,
          PriceStatsEntity
        > {
  $$DailyPriceStatsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PriceSourcesTable _sourceCodeTable(_$PowerbillDatabase db) => db
      .priceSources
      .createAlias('price_stats__source_code__price_sources__code');

  $$PriceSourcesTableProcessedTableManager get sourceCode {
    final $_column = $_itemColumn<String>('source_code')!;

    final manager = $$PriceSourcesTableTableManager(
      $_db,
      $_db.priceSources,
    ).filter((f) => f.code.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceCodeTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DailyPriceStatsTableFilterComposer
    extends Composer<_$PowerbillDatabase, $DailyPriceStatsTable> {
  $$DailyPriceStatsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalCount => $composableBuilder(
    column: $table.intervalCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get minAmount => $composableBuilder(
    column: $table.minAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get maxAmount => $composableBuilder(
    column: $table.maxAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get averageAmount => $composableBuilder(
    column: $table.averageAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fetchedAtMillis => $composableBuilder(
    column: $table.fetchedAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  $$PriceSourcesTableFilterComposer get sourceCode {
    final $$PriceSourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceCode,
      referencedTable: $db.priceSources,
      getReferencedColumn: (t) => t.code,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PriceSourcesTableFilterComposer(
            $db: $db,
            $table: $db.priceSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DailyPriceStatsTableOrderingComposer
    extends Composer<_$PowerbillDatabase, $DailyPriceStatsTable> {
  $$DailyPriceStatsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalCount => $composableBuilder(
    column: $table.intervalCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get minAmount => $composableBuilder(
    column: $table.minAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get maxAmount => $composableBuilder(
    column: $table.maxAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get averageAmount => $composableBuilder(
    column: $table.averageAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fetchedAtMillis => $composableBuilder(
    column: $table.fetchedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  $$PriceSourcesTableOrderingComposer get sourceCode {
    final $$PriceSourcesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceCode,
      referencedTable: $db.priceSources,
      getReferencedColumn: (t) => t.code,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PriceSourcesTableOrderingComposer(
            $db: $db,
            $table: $db.priceSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DailyPriceStatsTableAnnotationComposer
    extends Composer<_$PowerbillDatabase, $DailyPriceStatsTable> {
  $$DailyPriceStatsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get localDate =>
      $composableBuilder(column: $table.localDate, builder: (column) => column);

  GeneratedColumn<int> get intervalCount => $composableBuilder(
    column: $table.intervalCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get minAmount =>
      $composableBuilder(column: $table.minAmount, builder: (column) => column);

  GeneratedColumn<String> get maxAmount =>
      $composableBuilder(column: $table.maxAmount, builder: (column) => column);

  GeneratedColumn<String> get averageAmount => $composableBuilder(
    column: $table.averageAmount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fetchedAtMillis => $composableBuilder(
    column: $table.fetchedAtMillis,
    builder: (column) => column,
  );

  $$PriceSourcesTableAnnotationComposer get sourceCode {
    final $$PriceSourcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceCode,
      referencedTable: $db.priceSources,
      getReferencedColumn: (t) => t.code,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PriceSourcesTableAnnotationComposer(
            $db: $db,
            $table: $db.priceSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DailyPriceStatsTableTableManager
    extends
        RootTableManager<
          _$PowerbillDatabase,
          $DailyPriceStatsTable,
          PriceStatsEntity,
          $$DailyPriceStatsTableFilterComposer,
          $$DailyPriceStatsTableOrderingComposer,
          $$DailyPriceStatsTableAnnotationComposer,
          $$DailyPriceStatsTableCreateCompanionBuilder,
          $$DailyPriceStatsTableUpdateCompanionBuilder,
          (PriceStatsEntity, $$DailyPriceStatsTableReferences),
          PriceStatsEntity,
          PrefetchHooks Function({bool sourceCode})
        > {
  $$DailyPriceStatsTableTableManager(
    _$PowerbillDatabase db,
    $DailyPriceStatsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyPriceStatsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyPriceStatsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyPriceStatsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> sourceCode = const Value.absent(),
                Value<String> localDate = const Value.absent(),
                Value<int> intervalCount = const Value.absent(),
                Value<String?> minAmount = const Value.absent(),
                Value<String?> maxAmount = const Value.absent(),
                Value<String?> averageAmount = const Value.absent(),
                Value<int> fetchedAtMillis = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailyPriceStatsCompanion(
                sourceCode: sourceCode,
                localDate: localDate,
                intervalCount: intervalCount,
                minAmount: minAmount,
                maxAmount: maxAmount,
                averageAmount: averageAmount,
                fetchedAtMillis: fetchedAtMillis,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String sourceCode,
                required String localDate,
                Value<int> intervalCount = const Value.absent(),
                Value<String?> minAmount = const Value.absent(),
                Value<String?> maxAmount = const Value.absent(),
                Value<String?> averageAmount = const Value.absent(),
                Value<int> fetchedAtMillis = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailyPriceStatsCompanion.insert(
                sourceCode: sourceCode,
                localDate: localDate,
                intervalCount: intervalCount,
                minAmount: minAmount,
                maxAmount: maxAmount,
                averageAmount: averageAmount,
                fetchedAtMillis: fetchedAtMillis,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$DailyPriceStatsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sourceCode = false}) {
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
                    if (sourceCode) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sourceCode,
                                referencedTable:
                                    $$DailyPriceStatsTableReferences
                                        ._sourceCodeTable(db),
                                referencedColumn:
                                    $$DailyPriceStatsTableReferences
                                        ._sourceCodeTable(db)
                                        .code,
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

typedef $$DailyPriceStatsTableProcessedTableManager =
    ProcessedTableManager<
      _$PowerbillDatabase,
      $DailyPriceStatsTable,
      PriceStatsEntity,
      $$DailyPriceStatsTableFilterComposer,
      $$DailyPriceStatsTableOrderingComposer,
      $$DailyPriceStatsTableAnnotationComposer,
      $$DailyPriceStatsTableCreateCompanionBuilder,
      $$DailyPriceStatsTableUpdateCompanionBuilder,
      (PriceStatsEntity, $$DailyPriceStatsTableReferences),
      PriceStatsEntity,
      PrefetchHooks Function({bool sourceCode})
    >;
typedef $$SubscriptionsTableCreateCompanionBuilder =
    SubscriptionsCompanion Function({
      required String deviceToken,
      Value<int> syncedAtMillis,
      Value<int> rowid,
    });
typedef $$SubscriptionsTableUpdateCompanionBuilder =
    SubscriptionsCompanion Function({
      Value<String> deviceToken,
      Value<int> syncedAtMillis,
      Value<int> rowid,
    });

final class $$SubscriptionsTableReferences
    extends
        BaseReferences<
          _$PowerbillDatabase,
          $SubscriptionsTable,
          SubscriptionEntity
        > {
  $$SubscriptionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $SubscriptionTopicsTable,
    List<SubscriptionTopicEntity>
  >
  _subscriptionTopicsRefsTable(_$PowerbillDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.subscriptionTopics,
        aliasName:
            'subscriptions__device_token__subscription_topics__device_token',
      );

  $$SubscriptionTopicsTableProcessedTableManager get subscriptionTopicsRefs {
    final manager =
        $$SubscriptionTopicsTableTableManager(
          $_db,
          $_db.subscriptionTopics,
        ).filter(
          (f) => f.deviceToken.deviceToken.sqlEquals(
            $_itemColumn<String>('device_token')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _subscriptionTopicsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SubscriptionsTableFilterComposer
    extends Composer<_$PowerbillDatabase, $SubscriptionsTable> {
  $$SubscriptionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get deviceToken => $composableBuilder(
    column: $table.deviceToken,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncedAtMillis => $composableBuilder(
    column: $table.syncedAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> subscriptionTopicsRefs(
    Expression<bool> Function($$SubscriptionTopicsTableFilterComposer f) f,
  ) {
    final $$SubscriptionTopicsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deviceToken,
      referencedTable: $db.subscriptionTopics,
      getReferencedColumn: (t) => t.deviceToken,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubscriptionTopicsTableFilterComposer(
            $db: $db,
            $table: $db.subscriptionTopics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SubscriptionsTableOrderingComposer
    extends Composer<_$PowerbillDatabase, $SubscriptionsTable> {
  $$SubscriptionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get deviceToken => $composableBuilder(
    column: $table.deviceToken,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncedAtMillis => $composableBuilder(
    column: $table.syncedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SubscriptionsTableAnnotationComposer
    extends Composer<_$PowerbillDatabase, $SubscriptionsTable> {
  $$SubscriptionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get deviceToken => $composableBuilder(
    column: $table.deviceToken,
    builder: (column) => column,
  );

  GeneratedColumn<int> get syncedAtMillis => $composableBuilder(
    column: $table.syncedAtMillis,
    builder: (column) => column,
  );

  Expression<T> subscriptionTopicsRefs<T extends Object>(
    Expression<T> Function($$SubscriptionTopicsTableAnnotationComposer a) f,
  ) {
    final $$SubscriptionTopicsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.deviceToken,
          referencedTable: $db.subscriptionTopics,
          getReferencedColumn: (t) => t.deviceToken,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SubscriptionTopicsTableAnnotationComposer(
                $db: $db,
                $table: $db.subscriptionTopics,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SubscriptionsTableTableManager
    extends
        RootTableManager<
          _$PowerbillDatabase,
          $SubscriptionsTable,
          SubscriptionEntity,
          $$SubscriptionsTableFilterComposer,
          $$SubscriptionsTableOrderingComposer,
          $$SubscriptionsTableAnnotationComposer,
          $$SubscriptionsTableCreateCompanionBuilder,
          $$SubscriptionsTableUpdateCompanionBuilder,
          (SubscriptionEntity, $$SubscriptionsTableReferences),
          SubscriptionEntity,
          PrefetchHooks Function({bool subscriptionTopicsRefs})
        > {
  $$SubscriptionsTableTableManager(
    _$PowerbillDatabase db,
    $SubscriptionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubscriptionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SubscriptionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SubscriptionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> deviceToken = const Value.absent(),
                Value<int> syncedAtMillis = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SubscriptionsCompanion(
                deviceToken: deviceToken,
                syncedAtMillis: syncedAtMillis,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String deviceToken,
                Value<int> syncedAtMillis = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SubscriptionsCompanion.insert(
                deviceToken: deviceToken,
                syncedAtMillis: syncedAtMillis,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SubscriptionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({subscriptionTopicsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (subscriptionTopicsRefs) db.subscriptionTopics,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (subscriptionTopicsRefs)
                    await $_getPrefetchedData<
                      SubscriptionEntity,
                      $SubscriptionsTable,
                      SubscriptionTopicEntity
                    >(
                      currentTable: table,
                      referencedTable: $$SubscriptionsTableReferences
                          ._subscriptionTopicsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$SubscriptionsTableReferences(
                            db,
                            table,
                            p0,
                          ).subscriptionTopicsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.deviceToken == item.deviceToken,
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

typedef $$SubscriptionsTableProcessedTableManager =
    ProcessedTableManager<
      _$PowerbillDatabase,
      $SubscriptionsTable,
      SubscriptionEntity,
      $$SubscriptionsTableFilterComposer,
      $$SubscriptionsTableOrderingComposer,
      $$SubscriptionsTableAnnotationComposer,
      $$SubscriptionsTableCreateCompanionBuilder,
      $$SubscriptionsTableUpdateCompanionBuilder,
      (SubscriptionEntity, $$SubscriptionsTableReferences),
      SubscriptionEntity,
      PrefetchHooks Function({bool subscriptionTopicsRefs})
    >;
typedef $$SubscriptionTopicsTableCreateCompanionBuilder =
    SubscriptionTopicsCompanion Function({
      required String deviceToken,
      required String topic,
      Value<int> rowid,
    });
typedef $$SubscriptionTopicsTableUpdateCompanionBuilder =
    SubscriptionTopicsCompanion Function({
      Value<String> deviceToken,
      Value<String> topic,
      Value<int> rowid,
    });

final class $$SubscriptionTopicsTableReferences
    extends
        BaseReferences<
          _$PowerbillDatabase,
          $SubscriptionTopicsTable,
          SubscriptionTopicEntity
        > {
  $$SubscriptionTopicsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SubscriptionsTable _deviceTokenTable(_$PowerbillDatabase db) =>
      db.subscriptions.createAlias(
        'subscription_topics__device_token__subscriptions__device_token',
      );

  $$SubscriptionsTableProcessedTableManager get deviceToken {
    final $_column = $_itemColumn<String>('device_token')!;

    final manager = $$SubscriptionsTableTableManager(
      $_db,
      $_db.subscriptions,
    ).filter((f) => f.deviceToken.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_deviceTokenTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SubscriptionTopicsTableFilterComposer
    extends Composer<_$PowerbillDatabase, $SubscriptionTopicsTable> {
  $$SubscriptionTopicsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get topic => $composableBuilder(
    column: $table.topic,
    builder: (column) => ColumnFilters(column),
  );

  $$SubscriptionsTableFilterComposer get deviceToken {
    final $$SubscriptionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deviceToken,
      referencedTable: $db.subscriptions,
      getReferencedColumn: (t) => t.deviceToken,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubscriptionsTableFilterComposer(
            $db: $db,
            $table: $db.subscriptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SubscriptionTopicsTableOrderingComposer
    extends Composer<_$PowerbillDatabase, $SubscriptionTopicsTable> {
  $$SubscriptionTopicsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get topic => $composableBuilder(
    column: $table.topic,
    builder: (column) => ColumnOrderings(column),
  );

  $$SubscriptionsTableOrderingComposer get deviceToken {
    final $$SubscriptionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deviceToken,
      referencedTable: $db.subscriptions,
      getReferencedColumn: (t) => t.deviceToken,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubscriptionsTableOrderingComposer(
            $db: $db,
            $table: $db.subscriptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SubscriptionTopicsTableAnnotationComposer
    extends Composer<_$PowerbillDatabase, $SubscriptionTopicsTable> {
  $$SubscriptionTopicsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get topic =>
      $composableBuilder(column: $table.topic, builder: (column) => column);

  $$SubscriptionsTableAnnotationComposer get deviceToken {
    final $$SubscriptionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deviceToken,
      referencedTable: $db.subscriptions,
      getReferencedColumn: (t) => t.deviceToken,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubscriptionsTableAnnotationComposer(
            $db: $db,
            $table: $db.subscriptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SubscriptionTopicsTableTableManager
    extends
        RootTableManager<
          _$PowerbillDatabase,
          $SubscriptionTopicsTable,
          SubscriptionTopicEntity,
          $$SubscriptionTopicsTableFilterComposer,
          $$SubscriptionTopicsTableOrderingComposer,
          $$SubscriptionTopicsTableAnnotationComposer,
          $$SubscriptionTopicsTableCreateCompanionBuilder,
          $$SubscriptionTopicsTableUpdateCompanionBuilder,
          (SubscriptionTopicEntity, $$SubscriptionTopicsTableReferences),
          SubscriptionTopicEntity,
          PrefetchHooks Function({bool deviceToken})
        > {
  $$SubscriptionTopicsTableTableManager(
    _$PowerbillDatabase db,
    $SubscriptionTopicsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubscriptionTopicsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SubscriptionTopicsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SubscriptionTopicsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> deviceToken = const Value.absent(),
                Value<String> topic = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SubscriptionTopicsCompanion(
                deviceToken: deviceToken,
                topic: topic,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String deviceToken,
                required String topic,
                Value<int> rowid = const Value.absent(),
              }) => SubscriptionTopicsCompanion.insert(
                deviceToken: deviceToken,
                topic: topic,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SubscriptionTopicsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({deviceToken = false}) {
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
                    if (deviceToken) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.deviceToken,
                                referencedTable:
                                    $$SubscriptionTopicsTableReferences
                                        ._deviceTokenTable(db),
                                referencedColumn:
                                    $$SubscriptionTopicsTableReferences
                                        ._deviceTokenTable(db)
                                        .deviceToken,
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

typedef $$SubscriptionTopicsTableProcessedTableManager =
    ProcessedTableManager<
      _$PowerbillDatabase,
      $SubscriptionTopicsTable,
      SubscriptionTopicEntity,
      $$SubscriptionTopicsTableFilterComposer,
      $$SubscriptionTopicsTableOrderingComposer,
      $$SubscriptionTopicsTableAnnotationComposer,
      $$SubscriptionTopicsTableCreateCompanionBuilder,
      $$SubscriptionTopicsTableUpdateCompanionBuilder,
      (SubscriptionTopicEntity, $$SubscriptionTopicsTableReferences),
      SubscriptionTopicEntity,
      PrefetchHooks Function({bool deviceToken})
    >;

class $PowerbillDatabaseManager {
  final _$PowerbillDatabase _db;
  $PowerbillDatabaseManager(this._db);
  $$PriceSourcesTableTableManager get priceSources =>
      $$PriceSourcesTableTableManager(_db, _db.priceSources);
  $$PowerbillsTableTableManager get powerbills =>
      $$PowerbillsTableTableManager(_db, _db.powerbills);
  $$DailyPriceStatsTableTableManager get dailyPriceStats =>
      $$DailyPriceStatsTableTableManager(_db, _db.dailyPriceStats);
  $$SubscriptionsTableTableManager get subscriptions =>
      $$SubscriptionsTableTableManager(_db, _db.subscriptions);
  $$SubscriptionTopicsTableTableManager get subscriptionTopics =>
      $$SubscriptionTopicsTableTableManager(_db, _db.subscriptionTopics);
}
