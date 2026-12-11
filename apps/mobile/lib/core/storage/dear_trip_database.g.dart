// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dear_trip_database.dart';

// ignore_for_file: type=lint
class $TripRecordsTable extends TripRecords
    with TableInfo<$TripRecordsTable, TripRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TripRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _destinationMeta = const VerificationMeta(
    'destination',
  );
  @override
  late final GeneratedColumn<String> destination = GeneratedColumn<String>(
    'destination',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _countryCodeMeta = const VerificationMeta(
    'countryCode',
  );
  @override
  late final GeneratedColumn<String> countryCode = GeneratedColumn<String>(
    'country_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _countryNameMeta = const VerificationMeta(
    'countryName',
  );
  @override
  late final GeneratedColumn<String> countryName = GeneratedColumn<String>(
    'country_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cityGeonameIdMeta = const VerificationMeta(
    'cityGeonameId',
  );
  @override
  late final GeneratedColumn<int> cityGeonameId = GeneratedColumn<int>(
    'city_geoname_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cityNameMeta = const VerificationMeta(
    'cityName',
  );
  @override
  late final GeneratedColumn<String> cityName = GeneratedColumn<String>(
    'city_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cityLatitudeMeta = const VerificationMeta(
    'cityLatitude',
  );
  @override
  late final GeneratedColumn<double> cityLatitude = GeneratedColumn<double>(
    'city_latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cityLongitudeMeta = const VerificationMeta(
    'cityLongitude',
  );
  @override
  late final GeneratedColumn<double> cityLongitude = GeneratedColumn<double>(
    'city_longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timezoneIdMeta = const VerificationMeta(
    'timezoneId',
  );
  @override
  late final GeneratedColumn<String> timezoneId = GeneratedColumn<String>(
    'timezone_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unlockAtUtcMeta = const VerificationMeta(
    'unlockAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> unlockAtUtc = GeneratedColumn<DateTime>(
    'unlock_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _replyLocaleMeta = const VerificationMeta(
    'replyLocale',
  );
  @override
  late final GeneratedColumn<String> replyLocale = GeneratedColumn<String>(
    'reply_locale',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _letterBodyMeta = const VerificationMeta(
    'letterBody',
  );
  @override
  late final GeneratedColumn<String> letterBody = GeneratedColumn<String>(
    'letter_body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> createdAtUtc = GeneratedColumn<DateTime>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAtUtc = GeneratedColumn<DateTime>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notificationEnabledMeta =
      const VerificationMeta('notificationEnabled');
  @override
  late final GeneratedColumn<bool> notificationEnabled = GeneratedColumn<bool>(
    'notification_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notification_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _openedAtUtcMeta = const VerificationMeta(
    'openedAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> openedAtUtc = GeneratedColumn<DateTime>(
    'opened_at_utc',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    destination,
    countryCode,
    countryName,
    cityGeonameId,
    cityName,
    cityLatitude,
    cityLongitude,
    startDate,
    endDate,
    timezoneId,
    unlockAtUtc,
    replyLocale,
    letterBody,
    status,
    createdAtUtc,
    updatedAtUtc,
    notificationEnabled,
    openedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trip_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<TripRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('destination')) {
      context.handle(
        _destinationMeta,
        destination.isAcceptableOrUnknown(
          data['destination']!,
          _destinationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_destinationMeta);
    }
    if (data.containsKey('country_code')) {
      context.handle(
        _countryCodeMeta,
        countryCode.isAcceptableOrUnknown(
          data['country_code']!,
          _countryCodeMeta,
        ),
      );
    }
    if (data.containsKey('country_name')) {
      context.handle(
        _countryNameMeta,
        countryName.isAcceptableOrUnknown(
          data['country_name']!,
          _countryNameMeta,
        ),
      );
    }
    if (data.containsKey('city_geoname_id')) {
      context.handle(
        _cityGeonameIdMeta,
        cityGeonameId.isAcceptableOrUnknown(
          data['city_geoname_id']!,
          _cityGeonameIdMeta,
        ),
      );
    }
    if (data.containsKey('city_name')) {
      context.handle(
        _cityNameMeta,
        cityName.isAcceptableOrUnknown(data['city_name']!, _cityNameMeta),
      );
    }
    if (data.containsKey('city_latitude')) {
      context.handle(
        _cityLatitudeMeta,
        cityLatitude.isAcceptableOrUnknown(
          data['city_latitude']!,
          _cityLatitudeMeta,
        ),
      );
    }
    if (data.containsKey('city_longitude')) {
      context.handle(
        _cityLongitudeMeta,
        cityLongitude.isAcceptableOrUnknown(
          data['city_longitude']!,
          _cityLongitudeMeta,
        ),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('timezone_id')) {
      context.handle(
        _timezoneIdMeta,
        timezoneId.isAcceptableOrUnknown(data['timezone_id']!, _timezoneIdMeta),
      );
    } else if (isInserting) {
      context.missing(_timezoneIdMeta);
    }
    if (data.containsKey('unlock_at_utc')) {
      context.handle(
        _unlockAtUtcMeta,
        unlockAtUtc.isAcceptableOrUnknown(
          data['unlock_at_utc']!,
          _unlockAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_unlockAtUtcMeta);
    }
    if (data.containsKey('reply_locale')) {
      context.handle(
        _replyLocaleMeta,
        replyLocale.isAcceptableOrUnknown(
          data['reply_locale']!,
          _replyLocaleMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_replyLocaleMeta);
    }
    if (data.containsKey('letter_body')) {
      context.handle(
        _letterBodyMeta,
        letterBody.isAcceptableOrUnknown(data['letter_body']!, _letterBodyMeta),
      );
    } else if (isInserting) {
      context.missing(_letterBodyMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('notification_enabled')) {
      context.handle(
        _notificationEnabledMeta,
        notificationEnabled.isAcceptableOrUnknown(
          data['notification_enabled']!,
          _notificationEnabledMeta,
        ),
      );
    }
    if (data.containsKey('opened_at_utc')) {
      context.handle(
        _openedAtUtcMeta,
        openedAtUtc.isAcceptableOrUnknown(
          data['opened_at_utc']!,
          _openedAtUtcMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TripRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TripRecord(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}id'],
          )!,
      destination:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}destination'],
          )!,
      countryCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}country_code'],
      ),
      countryName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}country_name'],
      ),
      cityGeonameId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}city_geoname_id'],
      ),
      cityName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}city_name'],
      ),
      cityLatitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}city_latitude'],
      ),
      cityLongitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}city_longitude'],
      ),
      startDate:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}start_date'],
          )!,
      endDate:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}end_date'],
          )!,
      timezoneId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}timezone_id'],
          )!,
      unlockAtUtc:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}unlock_at_utc'],
          )!,
      replyLocale:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}reply_locale'],
          )!,
      letterBody:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}letter_body'],
          )!,
      status:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}status'],
          )!,
      createdAtUtc:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}created_at_utc'],
          )!,
      updatedAtUtc:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}updated_at_utc'],
          )!,
      notificationEnabled:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}notification_enabled'],
          )!,
      openedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}opened_at_utc'],
      ),
    );
  }

  @override
  $TripRecordsTable createAlias(String alias) {
    return $TripRecordsTable(attachedDatabase, alias);
  }
}

class TripRecord extends DataClass implements Insertable<TripRecord> {
  final String id;
  final String destination;
  final String? countryCode;
  final String? countryName;
  final int? cityGeonameId;
  final String? cityName;
  final double? cityLatitude;
  final double? cityLongitude;
  final DateTime startDate;
  final DateTime endDate;
  final String timezoneId;
  final DateTime unlockAtUtc;
  final String replyLocale;
  final String letterBody;
  final String status;
  final DateTime createdAtUtc;
  final DateTime updatedAtUtc;
  final bool notificationEnabled;
  final DateTime? openedAtUtc;
  const TripRecord({
    required this.id,
    required this.destination,
    this.countryCode,
    this.countryName,
    this.cityGeonameId,
    this.cityName,
    this.cityLatitude,
    this.cityLongitude,
    required this.startDate,
    required this.endDate,
    required this.timezoneId,
    required this.unlockAtUtc,
    required this.replyLocale,
    required this.letterBody,
    required this.status,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.notificationEnabled,
    this.openedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['destination'] = Variable<String>(destination);
    if (!nullToAbsent || countryCode != null) {
      map['country_code'] = Variable<String>(countryCode);
    }
    if (!nullToAbsent || countryName != null) {
      map['country_name'] = Variable<String>(countryName);
    }
    if (!nullToAbsent || cityGeonameId != null) {
      map['city_geoname_id'] = Variable<int>(cityGeonameId);
    }
    if (!nullToAbsent || cityName != null) {
      map['city_name'] = Variable<String>(cityName);
    }
    if (!nullToAbsent || cityLatitude != null) {
      map['city_latitude'] = Variable<double>(cityLatitude);
    }
    if (!nullToAbsent || cityLongitude != null) {
      map['city_longitude'] = Variable<double>(cityLongitude);
    }
    map['start_date'] = Variable<DateTime>(startDate);
    map['end_date'] = Variable<DateTime>(endDate);
    map['timezone_id'] = Variable<String>(timezoneId);
    map['unlock_at_utc'] = Variable<DateTime>(unlockAtUtc);
    map['reply_locale'] = Variable<String>(replyLocale);
    map['letter_body'] = Variable<String>(letterBody);
    map['status'] = Variable<String>(status);
    map['created_at_utc'] = Variable<DateTime>(createdAtUtc);
    map['updated_at_utc'] = Variable<DateTime>(updatedAtUtc);
    map['notification_enabled'] = Variable<bool>(notificationEnabled);
    if (!nullToAbsent || openedAtUtc != null) {
      map['opened_at_utc'] = Variable<DateTime>(openedAtUtc);
    }
    return map;
  }

  TripRecordsCompanion toCompanion(bool nullToAbsent) {
    return TripRecordsCompanion(
      id: Value(id),
      destination: Value(destination),
      countryCode:
          countryCode == null && nullToAbsent
              ? const Value.absent()
              : Value(countryCode),
      countryName:
          countryName == null && nullToAbsent
              ? const Value.absent()
              : Value(countryName),
      cityGeonameId:
          cityGeonameId == null && nullToAbsent
              ? const Value.absent()
              : Value(cityGeonameId),
      cityName:
          cityName == null && nullToAbsent
              ? const Value.absent()
              : Value(cityName),
      cityLatitude:
          cityLatitude == null && nullToAbsent
              ? const Value.absent()
              : Value(cityLatitude),
      cityLongitude:
          cityLongitude == null && nullToAbsent
              ? const Value.absent()
              : Value(cityLongitude),
      startDate: Value(startDate),
      endDate: Value(endDate),
      timezoneId: Value(timezoneId),
      unlockAtUtc: Value(unlockAtUtc),
      replyLocale: Value(replyLocale),
      letterBody: Value(letterBody),
      status: Value(status),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      notificationEnabled: Value(notificationEnabled),
      openedAtUtc:
          openedAtUtc == null && nullToAbsent
              ? const Value.absent()
              : Value(openedAtUtc),
    );
  }

  factory TripRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TripRecord(
      id: serializer.fromJson<String>(json['id']),
      destination: serializer.fromJson<String>(json['destination']),
      countryCode: serializer.fromJson<String?>(json['countryCode']),
      countryName: serializer.fromJson<String?>(json['countryName']),
      cityGeonameId: serializer.fromJson<int?>(json['cityGeonameId']),
      cityName: serializer.fromJson<String?>(json['cityName']),
      cityLatitude: serializer.fromJson<double?>(json['cityLatitude']),
      cityLongitude: serializer.fromJson<double?>(json['cityLongitude']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime>(json['endDate']),
      timezoneId: serializer.fromJson<String>(json['timezoneId']),
      unlockAtUtc: serializer.fromJson<DateTime>(json['unlockAtUtc']),
      replyLocale: serializer.fromJson<String>(json['replyLocale']),
      letterBody: serializer.fromJson<String>(json['letterBody']),
      status: serializer.fromJson<String>(json['status']),
      createdAtUtc: serializer.fromJson<DateTime>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<DateTime>(json['updatedAtUtc']),
      notificationEnabled: serializer.fromJson<bool>(
        json['notificationEnabled'],
      ),
      openedAtUtc: serializer.fromJson<DateTime?>(json['openedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'destination': serializer.toJson<String>(destination),
      'countryCode': serializer.toJson<String?>(countryCode),
      'countryName': serializer.toJson<String?>(countryName),
      'cityGeonameId': serializer.toJson<int?>(cityGeonameId),
      'cityName': serializer.toJson<String?>(cityName),
      'cityLatitude': serializer.toJson<double?>(cityLatitude),
      'cityLongitude': serializer.toJson<double?>(cityLongitude),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime>(endDate),
      'timezoneId': serializer.toJson<String>(timezoneId),
      'unlockAtUtc': serializer.toJson<DateTime>(unlockAtUtc),
      'replyLocale': serializer.toJson<String>(replyLocale),
      'letterBody': serializer.toJson<String>(letterBody),
      'status': serializer.toJson<String>(status),
      'createdAtUtc': serializer.toJson<DateTime>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<DateTime>(updatedAtUtc),
      'notificationEnabled': serializer.toJson<bool>(notificationEnabled),
      'openedAtUtc': serializer.toJson<DateTime?>(openedAtUtc),
    };
  }

  TripRecord copyWith({
    String? id,
    String? destination,
    Value<String?> countryCode = const Value.absent(),
    Value<String?> countryName = const Value.absent(),
    Value<int?> cityGeonameId = const Value.absent(),
    Value<String?> cityName = const Value.absent(),
    Value<double?> cityLatitude = const Value.absent(),
    Value<double?> cityLongitude = const Value.absent(),
    DateTime? startDate,
    DateTime? endDate,
    String? timezoneId,
    DateTime? unlockAtUtc,
    String? replyLocale,
    String? letterBody,
    String? status,
    DateTime? createdAtUtc,
    DateTime? updatedAtUtc,
    bool? notificationEnabled,
    Value<DateTime?> openedAtUtc = const Value.absent(),
  }) => TripRecord(
    id: id ?? this.id,
    destination: destination ?? this.destination,
    countryCode: countryCode.present ? countryCode.value : this.countryCode,
    countryName: countryName.present ? countryName.value : this.countryName,
    cityGeonameId:
        cityGeonameId.present ? cityGeonameId.value : this.cityGeonameId,
    cityName: cityName.present ? cityName.value : this.cityName,
    cityLatitude: cityLatitude.present ? cityLatitude.value : this.cityLatitude,
    cityLongitude:
        cityLongitude.present ? cityLongitude.value : this.cityLongitude,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    timezoneId: timezoneId ?? this.timezoneId,
    unlockAtUtc: unlockAtUtc ?? this.unlockAtUtc,
    replyLocale: replyLocale ?? this.replyLocale,
    letterBody: letterBody ?? this.letterBody,
    status: status ?? this.status,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    notificationEnabled: notificationEnabled ?? this.notificationEnabled,
    openedAtUtc: openedAtUtc.present ? openedAtUtc.value : this.openedAtUtc,
  );
  TripRecord copyWithCompanion(TripRecordsCompanion data) {
    return TripRecord(
      id: data.id.present ? data.id.value : this.id,
      destination:
          data.destination.present ? data.destination.value : this.destination,
      countryCode:
          data.countryCode.present ? data.countryCode.value : this.countryCode,
      countryName:
          data.countryName.present ? data.countryName.value : this.countryName,
      cityGeonameId:
          data.cityGeonameId.present
              ? data.cityGeonameId.value
              : this.cityGeonameId,
      cityName: data.cityName.present ? data.cityName.value : this.cityName,
      cityLatitude:
          data.cityLatitude.present
              ? data.cityLatitude.value
              : this.cityLatitude,
      cityLongitude:
          data.cityLongitude.present
              ? data.cityLongitude.value
              : this.cityLongitude,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      timezoneId:
          data.timezoneId.present ? data.timezoneId.value : this.timezoneId,
      unlockAtUtc:
          data.unlockAtUtc.present ? data.unlockAtUtc.value : this.unlockAtUtc,
      replyLocale:
          data.replyLocale.present ? data.replyLocale.value : this.replyLocale,
      letterBody:
          data.letterBody.present ? data.letterBody.value : this.letterBody,
      status: data.status.present ? data.status.value : this.status,
      createdAtUtc:
          data.createdAtUtc.present
              ? data.createdAtUtc.value
              : this.createdAtUtc,
      updatedAtUtc:
          data.updatedAtUtc.present
              ? data.updatedAtUtc.value
              : this.updatedAtUtc,
      notificationEnabled:
          data.notificationEnabled.present
              ? data.notificationEnabled.value
              : this.notificationEnabled,
      openedAtUtc:
          data.openedAtUtc.present ? data.openedAtUtc.value : this.openedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TripRecord(')
          ..write('id: $id, ')
          ..write('destination: $destination, ')
          ..write('countryCode: $countryCode, ')
          ..write('countryName: $countryName, ')
          ..write('cityGeonameId: $cityGeonameId, ')
          ..write('cityName: $cityName, ')
          ..write('cityLatitude: $cityLatitude, ')
          ..write('cityLongitude: $cityLongitude, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('timezoneId: $timezoneId, ')
          ..write('unlockAtUtc: $unlockAtUtc, ')
          ..write('replyLocale: $replyLocale, ')
          ..write('letterBody: $letterBody, ')
          ..write('status: $status, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('notificationEnabled: $notificationEnabled, ')
          ..write('openedAtUtc: $openedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    destination,
    countryCode,
    countryName,
    cityGeonameId,
    cityName,
    cityLatitude,
    cityLongitude,
    startDate,
    endDate,
    timezoneId,
    unlockAtUtc,
    replyLocale,
    letterBody,
    status,
    createdAtUtc,
    updatedAtUtc,
    notificationEnabled,
    openedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TripRecord &&
          other.id == this.id &&
          other.destination == this.destination &&
          other.countryCode == this.countryCode &&
          other.countryName == this.countryName &&
          other.cityGeonameId == this.cityGeonameId &&
          other.cityName == this.cityName &&
          other.cityLatitude == this.cityLatitude &&
          other.cityLongitude == this.cityLongitude &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.timezoneId == this.timezoneId &&
          other.unlockAtUtc == this.unlockAtUtc &&
          other.replyLocale == this.replyLocale &&
          other.letterBody == this.letterBody &&
          other.status == this.status &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.notificationEnabled == this.notificationEnabled &&
          other.openedAtUtc == this.openedAtUtc);
}

class TripRecordsCompanion extends UpdateCompanion<TripRecord> {
  final Value<String> id;
  final Value<String> destination;
  final Value<String?> countryCode;
  final Value<String?> countryName;
  final Value<int?> cityGeonameId;
  final Value<String?> cityName;
  final Value<double?> cityLatitude;
  final Value<double?> cityLongitude;
  final Value<DateTime> startDate;
  final Value<DateTime> endDate;
  final Value<String> timezoneId;
  final Value<DateTime> unlockAtUtc;
  final Value<String> replyLocale;
  final Value<String> letterBody;
  final Value<String> status;
  final Value<DateTime> createdAtUtc;
  final Value<DateTime> updatedAtUtc;
  final Value<bool> notificationEnabled;
  final Value<DateTime?> openedAtUtc;
  final Value<int> rowid;
  const TripRecordsCompanion({
    this.id = const Value.absent(),
    this.destination = const Value.absent(),
    this.countryCode = const Value.absent(),
    this.countryName = const Value.absent(),
    this.cityGeonameId = const Value.absent(),
    this.cityName = const Value.absent(),
    this.cityLatitude = const Value.absent(),
    this.cityLongitude = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.timezoneId = const Value.absent(),
    this.unlockAtUtc = const Value.absent(),
    this.replyLocale = const Value.absent(),
    this.letterBody = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.notificationEnabled = const Value.absent(),
    this.openedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TripRecordsCompanion.insert({
    required String id,
    required String destination,
    this.countryCode = const Value.absent(),
    this.countryName = const Value.absent(),
    this.cityGeonameId = const Value.absent(),
    this.cityName = const Value.absent(),
    this.cityLatitude = const Value.absent(),
    this.cityLongitude = const Value.absent(),
    required DateTime startDate,
    required DateTime endDate,
    required String timezoneId,
    required DateTime unlockAtUtc,
    required String replyLocale,
    required String letterBody,
    required String status,
    required DateTime createdAtUtc,
    required DateTime updatedAtUtc,
    this.notificationEnabled = const Value.absent(),
    this.openedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       destination = Value(destination),
       startDate = Value(startDate),
       endDate = Value(endDate),
       timezoneId = Value(timezoneId),
       unlockAtUtc = Value(unlockAtUtc),
       replyLocale = Value(replyLocale),
       letterBody = Value(letterBody),
       status = Value(status),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc);
  static Insertable<TripRecord> custom({
    Expression<String>? id,
    Expression<String>? destination,
    Expression<String>? countryCode,
    Expression<String>? countryName,
    Expression<int>? cityGeonameId,
    Expression<String>? cityName,
    Expression<double>? cityLatitude,
    Expression<double>? cityLongitude,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<String>? timezoneId,
    Expression<DateTime>? unlockAtUtc,
    Expression<String>? replyLocale,
    Expression<String>? letterBody,
    Expression<String>? status,
    Expression<DateTime>? createdAtUtc,
    Expression<DateTime>? updatedAtUtc,
    Expression<bool>? notificationEnabled,
    Expression<DateTime>? openedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (destination != null) 'destination': destination,
      if (countryCode != null) 'country_code': countryCode,
      if (countryName != null) 'country_name': countryName,
      if (cityGeonameId != null) 'city_geoname_id': cityGeonameId,
      if (cityName != null) 'city_name': cityName,
      if (cityLatitude != null) 'city_latitude': cityLatitude,
      if (cityLongitude != null) 'city_longitude': cityLongitude,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (timezoneId != null) 'timezone_id': timezoneId,
      if (unlockAtUtc != null) 'unlock_at_utc': unlockAtUtc,
      if (replyLocale != null) 'reply_locale': replyLocale,
      if (letterBody != null) 'letter_body': letterBody,
      if (status != null) 'status': status,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (notificationEnabled != null)
        'notification_enabled': notificationEnabled,
      if (openedAtUtc != null) 'opened_at_utc': openedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TripRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? destination,
    Value<String?>? countryCode,
    Value<String?>? countryName,
    Value<int?>? cityGeonameId,
    Value<String?>? cityName,
    Value<double?>? cityLatitude,
    Value<double?>? cityLongitude,
    Value<DateTime>? startDate,
    Value<DateTime>? endDate,
    Value<String>? timezoneId,
    Value<DateTime>? unlockAtUtc,
    Value<String>? replyLocale,
    Value<String>? letterBody,
    Value<String>? status,
    Value<DateTime>? createdAtUtc,
    Value<DateTime>? updatedAtUtc,
    Value<bool>? notificationEnabled,
    Value<DateTime?>? openedAtUtc,
    Value<int>? rowid,
  }) {
    return TripRecordsCompanion(
      id: id ?? this.id,
      destination: destination ?? this.destination,
      countryCode: countryCode ?? this.countryCode,
      countryName: countryName ?? this.countryName,
      cityGeonameId: cityGeonameId ?? this.cityGeonameId,
      cityName: cityName ?? this.cityName,
      cityLatitude: cityLatitude ?? this.cityLatitude,
      cityLongitude: cityLongitude ?? this.cityLongitude,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      timezoneId: timezoneId ?? this.timezoneId,
      unlockAtUtc: unlockAtUtc ?? this.unlockAtUtc,
      replyLocale: replyLocale ?? this.replyLocale,
      letterBody: letterBody ?? this.letterBody,
      status: status ?? this.status,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      notificationEnabled: notificationEnabled ?? this.notificationEnabled,
      openedAtUtc: openedAtUtc ?? this.openedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (destination.present) {
      map['destination'] = Variable<String>(destination.value);
    }
    if (countryCode.present) {
      map['country_code'] = Variable<String>(countryCode.value);
    }
    if (countryName.present) {
      map['country_name'] = Variable<String>(countryName.value);
    }
    if (cityGeonameId.present) {
      map['city_geoname_id'] = Variable<int>(cityGeonameId.value);
    }
    if (cityName.present) {
      map['city_name'] = Variable<String>(cityName.value);
    }
    if (cityLatitude.present) {
      map['city_latitude'] = Variable<double>(cityLatitude.value);
    }
    if (cityLongitude.present) {
      map['city_longitude'] = Variable<double>(cityLongitude.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (timezoneId.present) {
      map['timezone_id'] = Variable<String>(timezoneId.value);
    }
    if (unlockAtUtc.present) {
      map['unlock_at_utc'] = Variable<DateTime>(unlockAtUtc.value);
    }
    if (replyLocale.present) {
      map['reply_locale'] = Variable<String>(replyLocale.value);
    }
    if (letterBody.present) {
      map['letter_body'] = Variable<String>(letterBody.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<DateTime>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<DateTime>(updatedAtUtc.value);
    }
    if (notificationEnabled.present) {
      map['notification_enabled'] = Variable<bool>(notificationEnabled.value);
    }
    if (openedAtUtc.present) {
      map['opened_at_utc'] = Variable<DateTime>(openedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TripRecordsCompanion(')
          ..write('id: $id, ')
          ..write('destination: $destination, ')
          ..write('countryCode: $countryCode, ')
          ..write('countryName: $countryName, ')
          ..write('cityGeonameId: $cityGeonameId, ')
          ..write('cityName: $cityName, ')
          ..write('cityLatitude: $cityLatitude, ')
          ..write('cityLongitude: $cityLongitude, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('timezoneId: $timezoneId, ')
          ..write('unlockAtUtc: $unlockAtUtc, ')
          ..write('replyLocale: $replyLocale, ')
          ..write('letterBody: $letterBody, ')
          ..write('status: $status, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('notificationEnabled: $notificationEnabled, ')
          ..write('openedAtUtc: $openedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OpeningNotificationRecordsTable extends OpeningNotificationRecords
    with
        TableInfo<$OpeningNotificationRecordsTable, OpeningNotificationRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OpeningNotificationRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  @override
  late final GeneratedColumn<String> tripId = GeneratedColumn<String>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _targetUtcMeta = const VerificationMeta(
    'targetUtc',
  );
  @override
  late final GeneratedColumn<DateTime> targetUtc = GeneratedColumn<DateTime>(
    'target_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('needs_schedule'),
  );
  static const VerificationMeta _contentKeyMeta = const VerificationMeta(
    'contentKey',
  );
  @override
  late final GeneratedColumn<String> contentKey = GeneratedColumn<String>(
    'content_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tripId,
    targetUtc,
    state,
    contentKey,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'opening_notification_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<OpeningNotificationRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('target_utc')) {
      context.handle(
        _targetUtcMeta,
        targetUtc.isAcceptableOrUnknown(data['target_utc']!, _targetUtcMeta),
      );
    } else if (isInserting) {
      context.missing(_targetUtcMeta);
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    }
    if (data.containsKey('content_key')) {
      context.handle(
        _contentKeyMeta,
        contentKey.isAcceptableOrUnknown(data['content_key']!, _contentKeyMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OpeningNotificationRecord map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OpeningNotificationRecord(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      tripId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}trip_id'],
          )!,
      targetUtc:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}target_utc'],
          )!,
      state:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}state'],
          )!,
      contentKey:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}content_key'],
          )!,
    );
  }

  @override
  $OpeningNotificationRecordsTable createAlias(String alias) {
    return $OpeningNotificationRecordsTable(attachedDatabase, alias);
  }
}

class OpeningNotificationRecord extends DataClass
    implements Insertable<OpeningNotificationRecord> {
  final int id;
  final String tripId;
  final DateTime targetUtc;
  final String state;
  final String contentKey;
  const OpeningNotificationRecord({
    required this.id,
    required this.tripId,
    required this.targetUtc,
    required this.state,
    required this.contentKey,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['trip_id'] = Variable<String>(tripId);
    map['target_utc'] = Variable<DateTime>(targetUtc);
    map['state'] = Variable<String>(state);
    map['content_key'] = Variable<String>(contentKey);
    return map;
  }

  OpeningNotificationRecordsCompanion toCompanion(bool nullToAbsent) {
    return OpeningNotificationRecordsCompanion(
      id: Value(id),
      tripId: Value(tripId),
      targetUtc: Value(targetUtc),
      state: Value(state),
      contentKey: Value(contentKey),
    );
  }

  factory OpeningNotificationRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OpeningNotificationRecord(
      id: serializer.fromJson<int>(json['id']),
      tripId: serializer.fromJson<String>(json['tripId']),
      targetUtc: serializer.fromJson<DateTime>(json['targetUtc']),
      state: serializer.fromJson<String>(json['state']),
      contentKey: serializer.fromJson<String>(json['contentKey']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'tripId': serializer.toJson<String>(tripId),
      'targetUtc': serializer.toJson<DateTime>(targetUtc),
      'state': serializer.toJson<String>(state),
      'contentKey': serializer.toJson<String>(contentKey),
    };
  }

  OpeningNotificationRecord copyWith({
    int? id,
    String? tripId,
    DateTime? targetUtc,
    String? state,
    String? contentKey,
  }) => OpeningNotificationRecord(
    id: id ?? this.id,
    tripId: tripId ?? this.tripId,
    targetUtc: targetUtc ?? this.targetUtc,
    state: state ?? this.state,
    contentKey: contentKey ?? this.contentKey,
  );
  OpeningNotificationRecord copyWithCompanion(
    OpeningNotificationRecordsCompanion data,
  ) {
    return OpeningNotificationRecord(
      id: data.id.present ? data.id.value : this.id,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      targetUtc: data.targetUtc.present ? data.targetUtc.value : this.targetUtc,
      state: data.state.present ? data.state.value : this.state,
      contentKey:
          data.contentKey.present ? data.contentKey.value : this.contentKey,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OpeningNotificationRecord(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('targetUtc: $targetUtc, ')
          ..write('state: $state, ')
          ..write('contentKey: $contentKey')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, tripId, targetUtc, state, contentKey);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OpeningNotificationRecord &&
          other.id == this.id &&
          other.tripId == this.tripId &&
          other.targetUtc == this.targetUtc &&
          other.state == this.state &&
          other.contentKey == this.contentKey);
}

class OpeningNotificationRecordsCompanion
    extends UpdateCompanion<OpeningNotificationRecord> {
  final Value<int> id;
  final Value<String> tripId;
  final Value<DateTime> targetUtc;
  final Value<String> state;
  final Value<String> contentKey;
  const OpeningNotificationRecordsCompanion({
    this.id = const Value.absent(),
    this.tripId = const Value.absent(),
    this.targetUtc = const Value.absent(),
    this.state = const Value.absent(),
    this.contentKey = const Value.absent(),
  });
  OpeningNotificationRecordsCompanion.insert({
    this.id = const Value.absent(),
    required String tripId,
    required DateTime targetUtc,
    this.state = const Value.absent(),
    this.contentKey = const Value.absent(),
  }) : tripId = Value(tripId),
       targetUtc = Value(targetUtc);
  static Insertable<OpeningNotificationRecord> custom({
    Expression<int>? id,
    Expression<String>? tripId,
    Expression<DateTime>? targetUtc,
    Expression<String>? state,
    Expression<String>? contentKey,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tripId != null) 'trip_id': tripId,
      if (targetUtc != null) 'target_utc': targetUtc,
      if (state != null) 'state': state,
      if (contentKey != null) 'content_key': contentKey,
    });
  }

  OpeningNotificationRecordsCompanion copyWith({
    Value<int>? id,
    Value<String>? tripId,
    Value<DateTime>? targetUtc,
    Value<String>? state,
    Value<String>? contentKey,
  }) {
    return OpeningNotificationRecordsCompanion(
      id: id ?? this.id,
      tripId: tripId ?? this.tripId,
      targetUtc: targetUtc ?? this.targetUtc,
      state: state ?? this.state,
      contentKey: contentKey ?? this.contentKey,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<String>(tripId.value);
    }
    if (targetUtc.present) {
      map['target_utc'] = Variable<DateTime>(targetUtc.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (contentKey.present) {
      map['content_key'] = Variable<String>(contentKey.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OpeningNotificationRecordsCompanion(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('targetUtc: $targetUtc, ')
          ..write('state: $state, ')
          ..write('contentKey: $contentKey')
          ..write(')'))
        .toString();
  }
}

class $NotificationSettingsRecordsTable extends NotificationSettingsRecords
    with
        TableInfo<
          $NotificationSettingsRecordsTable,
          NotificationSettingsRecord
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NotificationSettingsRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startupPromptedMeta = const VerificationMeta(
    'startupPrompted',
  );
  @override
  late final GeneratedColumn<bool> startupPrompted = GeneratedColumn<bool>(
    'startup_prompted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("startup_prompted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _hideDestinationMeta = const VerificationMeta(
    'hideDestination',
  );
  @override
  late final GeneratedColumn<bool> hideDestination = GeneratedColumn<bool>(
    'hide_destination',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hide_destination" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startupPrompted,
    enabled,
    hideDestination,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'notification_settings_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<NotificationSettingsRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('startup_prompted')) {
      context.handle(
        _startupPromptedMeta,
        startupPrompted.isAcceptableOrUnknown(
          data['startup_prompted']!,
          _startupPromptedMeta,
        ),
      );
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('hide_destination')) {
      context.handle(
        _hideDestinationMeta,
        hideDestination.isAcceptableOrUnknown(
          data['hide_destination']!,
          _hideDestinationMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NotificationSettingsRecord map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NotificationSettingsRecord(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      startupPrompted:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}startup_prompted'],
          )!,
      enabled:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}enabled'],
          )!,
      hideDestination:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}hide_destination'],
          )!,
    );
  }

  @override
  $NotificationSettingsRecordsTable createAlias(String alias) {
    return $NotificationSettingsRecordsTable(attachedDatabase, alias);
  }
}

class NotificationSettingsRecord extends DataClass
    implements Insertable<NotificationSettingsRecord> {
  final int id;
  final bool startupPrompted;
  final bool enabled;
  final bool hideDestination;
  const NotificationSettingsRecord({
    required this.id,
    required this.startupPrompted,
    required this.enabled,
    required this.hideDestination,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['startup_prompted'] = Variable<bool>(startupPrompted);
    map['enabled'] = Variable<bool>(enabled);
    map['hide_destination'] = Variable<bool>(hideDestination);
    return map;
  }

  NotificationSettingsRecordsCompanion toCompanion(bool nullToAbsent) {
    return NotificationSettingsRecordsCompanion(
      id: Value(id),
      startupPrompted: Value(startupPrompted),
      enabled: Value(enabled),
      hideDestination: Value(hideDestination),
    );
  }

  factory NotificationSettingsRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NotificationSettingsRecord(
      id: serializer.fromJson<int>(json['id']),
      startupPrompted: serializer.fromJson<bool>(json['startupPrompted']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      hideDestination: serializer.fromJson<bool>(json['hideDestination']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startupPrompted': serializer.toJson<bool>(startupPrompted),
      'enabled': serializer.toJson<bool>(enabled),
      'hideDestination': serializer.toJson<bool>(hideDestination),
    };
  }

  NotificationSettingsRecord copyWith({
    int? id,
    bool? startupPrompted,
    bool? enabled,
    bool? hideDestination,
  }) => NotificationSettingsRecord(
    id: id ?? this.id,
    startupPrompted: startupPrompted ?? this.startupPrompted,
    enabled: enabled ?? this.enabled,
    hideDestination: hideDestination ?? this.hideDestination,
  );
  NotificationSettingsRecord copyWithCompanion(
    NotificationSettingsRecordsCompanion data,
  ) {
    return NotificationSettingsRecord(
      id: data.id.present ? data.id.value : this.id,
      startupPrompted:
          data.startupPrompted.present
              ? data.startupPrompted.value
              : this.startupPrompted,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      hideDestination:
          data.hideDestination.present
              ? data.hideDestination.value
              : this.hideDestination,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NotificationSettingsRecord(')
          ..write('id: $id, ')
          ..write('startupPrompted: $startupPrompted, ')
          ..write('enabled: $enabled, ')
          ..write('hideDestination: $hideDestination')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, startupPrompted, enabled, hideDestination);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NotificationSettingsRecord &&
          other.id == this.id &&
          other.startupPrompted == this.startupPrompted &&
          other.enabled == this.enabled &&
          other.hideDestination == this.hideDestination);
}

class NotificationSettingsRecordsCompanion
    extends UpdateCompanion<NotificationSettingsRecord> {
  final Value<int> id;
  final Value<bool> startupPrompted;
  final Value<bool> enabled;
  final Value<bool> hideDestination;
  const NotificationSettingsRecordsCompanion({
    this.id = const Value.absent(),
    this.startupPrompted = const Value.absent(),
    this.enabled = const Value.absent(),
    this.hideDestination = const Value.absent(),
  });
  NotificationSettingsRecordsCompanion.insert({
    this.id = const Value.absent(),
    this.startupPrompted = const Value.absent(),
    this.enabled = const Value.absent(),
    this.hideDestination = const Value.absent(),
  });
  static Insertable<NotificationSettingsRecord> custom({
    Expression<int>? id,
    Expression<bool>? startupPrompted,
    Expression<bool>? enabled,
    Expression<bool>? hideDestination,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startupPrompted != null) 'startup_prompted': startupPrompted,
      if (enabled != null) 'enabled': enabled,
      if (hideDestination != null) 'hide_destination': hideDestination,
    });
  }

  NotificationSettingsRecordsCompanion copyWith({
    Value<int>? id,
    Value<bool>? startupPrompted,
    Value<bool>? enabled,
    Value<bool>? hideDestination,
  }) {
    return NotificationSettingsRecordsCompanion(
      id: id ?? this.id,
      startupPrompted: startupPrompted ?? this.startupPrompted,
      enabled: enabled ?? this.enabled,
      hideDestination: hideDestination ?? this.hideDestination,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (startupPrompted.present) {
      map['startup_prompted'] = Variable<bool>(startupPrompted.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (hideDestination.present) {
      map['hide_destination'] = Variable<bool>(hideDestination.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NotificationSettingsRecordsCompanion(')
          ..write('id: $id, ')
          ..write('startupPrompted: $startupPrompted, ')
          ..write('enabled: $enabled, ')
          ..write('hideDestination: $hideDestination')
          ..write(')'))
        .toString();
  }
}

class $MovementConsentRecordsTable extends MovementConsentRecords
    with TableInfo<$MovementConsentRecordsTable, MovementConsentRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MovementConsentRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  @override
  late final GeneratedColumn<String> tripId = GeneratedColumn<String>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _acceptedAtUtcMeta = const VerificationMeta(
    'acceptedAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> acceptedAtUtc =
      GeneratedColumn<DateTime>(
        'accepted_at_utc',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _sealedAtUtcMeta = const VerificationMeta(
    'sealedAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> sealedAtUtc = GeneratedColumn<DateTime>(
    'sealed_at_utc',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stoppedMeta = const VerificationMeta(
    'stopped',
  );
  @override
  late final GeneratedColumn<bool> stopped = GeneratedColumn<bool>(
    'stopped',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("stopped" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    tripId,
    version,
    acceptedAtUtc,
    sealedAtUtc,
    stopped,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'movement_consent_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<MovementConsentRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    } else if (isInserting) {
      context.missing(_versionMeta);
    }
    if (data.containsKey('accepted_at_utc')) {
      context.handle(
        _acceptedAtUtcMeta,
        acceptedAtUtc.isAcceptableOrUnknown(
          data['accepted_at_utc']!,
          _acceptedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_acceptedAtUtcMeta);
    }
    if (data.containsKey('sealed_at_utc')) {
      context.handle(
        _sealedAtUtcMeta,
        sealedAtUtc.isAcceptableOrUnknown(
          data['sealed_at_utc']!,
          _sealedAtUtcMeta,
        ),
      );
    }
    if (data.containsKey('stopped')) {
      context.handle(
        _stoppedMeta,
        stopped.isAcceptableOrUnknown(data['stopped']!, _stoppedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {tripId};
  @override
  MovementConsentRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MovementConsentRecord(
      tripId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}trip_id'],
          )!,
      version:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}version'],
          )!,
      acceptedAtUtc:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}accepted_at_utc'],
          )!,
      sealedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}sealed_at_utc'],
      ),
      stopped:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}stopped'],
          )!,
    );
  }

  @override
  $MovementConsentRecordsTable createAlias(String alias) {
    return $MovementConsentRecordsTable(attachedDatabase, alias);
  }
}

class MovementConsentRecord extends DataClass
    implements Insertable<MovementConsentRecord> {
  final String tripId;
  final int version;
  final DateTime acceptedAtUtc;
  final DateTime? sealedAtUtc;
  final bool stopped;
  const MovementConsentRecord({
    required this.tripId,
    required this.version,
    required this.acceptedAtUtc,
    this.sealedAtUtc,
    required this.stopped,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['trip_id'] = Variable<String>(tripId);
    map['version'] = Variable<int>(version);
    map['accepted_at_utc'] = Variable<DateTime>(acceptedAtUtc);
    if (!nullToAbsent || sealedAtUtc != null) {
      map['sealed_at_utc'] = Variable<DateTime>(sealedAtUtc);
    }
    map['stopped'] = Variable<bool>(stopped);
    return map;
  }

  MovementConsentRecordsCompanion toCompanion(bool nullToAbsent) {
    return MovementConsentRecordsCompanion(
      tripId: Value(tripId),
      version: Value(version),
      acceptedAtUtc: Value(acceptedAtUtc),
      sealedAtUtc:
          sealedAtUtc == null && nullToAbsent
              ? const Value.absent()
              : Value(sealedAtUtc),
      stopped: Value(stopped),
    );
  }

  factory MovementConsentRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MovementConsentRecord(
      tripId: serializer.fromJson<String>(json['tripId']),
      version: serializer.fromJson<int>(json['version']),
      acceptedAtUtc: serializer.fromJson<DateTime>(json['acceptedAtUtc']),
      sealedAtUtc: serializer.fromJson<DateTime?>(json['sealedAtUtc']),
      stopped: serializer.fromJson<bool>(json['stopped']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'tripId': serializer.toJson<String>(tripId),
      'version': serializer.toJson<int>(version),
      'acceptedAtUtc': serializer.toJson<DateTime>(acceptedAtUtc),
      'sealedAtUtc': serializer.toJson<DateTime?>(sealedAtUtc),
      'stopped': serializer.toJson<bool>(stopped),
    };
  }

  MovementConsentRecord copyWith({
    String? tripId,
    int? version,
    DateTime? acceptedAtUtc,
    Value<DateTime?> sealedAtUtc = const Value.absent(),
    bool? stopped,
  }) => MovementConsentRecord(
    tripId: tripId ?? this.tripId,
    version: version ?? this.version,
    acceptedAtUtc: acceptedAtUtc ?? this.acceptedAtUtc,
    sealedAtUtc: sealedAtUtc.present ? sealedAtUtc.value : this.sealedAtUtc,
    stopped: stopped ?? this.stopped,
  );
  MovementConsentRecord copyWithCompanion(
    MovementConsentRecordsCompanion data,
  ) {
    return MovementConsentRecord(
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      version: data.version.present ? data.version.value : this.version,
      acceptedAtUtc:
          data.acceptedAtUtc.present
              ? data.acceptedAtUtc.value
              : this.acceptedAtUtc,
      sealedAtUtc:
          data.sealedAtUtc.present ? data.sealedAtUtc.value : this.sealedAtUtc,
      stopped: data.stopped.present ? data.stopped.value : this.stopped,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MovementConsentRecord(')
          ..write('tripId: $tripId, ')
          ..write('version: $version, ')
          ..write('acceptedAtUtc: $acceptedAtUtc, ')
          ..write('sealedAtUtc: $sealedAtUtc, ')
          ..write('stopped: $stopped')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(tripId, version, acceptedAtUtc, sealedAtUtc, stopped);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MovementConsentRecord &&
          other.tripId == this.tripId &&
          other.version == this.version &&
          other.acceptedAtUtc == this.acceptedAtUtc &&
          other.sealedAtUtc == this.sealedAtUtc &&
          other.stopped == this.stopped);
}

class MovementConsentRecordsCompanion
    extends UpdateCompanion<MovementConsentRecord> {
  final Value<String> tripId;
  final Value<int> version;
  final Value<DateTime> acceptedAtUtc;
  final Value<DateTime?> sealedAtUtc;
  final Value<bool> stopped;
  final Value<int> rowid;
  const MovementConsentRecordsCompanion({
    this.tripId = const Value.absent(),
    this.version = const Value.absent(),
    this.acceptedAtUtc = const Value.absent(),
    this.sealedAtUtc = const Value.absent(),
    this.stopped = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MovementConsentRecordsCompanion.insert({
    required String tripId,
    required int version,
    required DateTime acceptedAtUtc,
    this.sealedAtUtc = const Value.absent(),
    this.stopped = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : tripId = Value(tripId),
       version = Value(version),
       acceptedAtUtc = Value(acceptedAtUtc);
  static Insertable<MovementConsentRecord> custom({
    Expression<String>? tripId,
    Expression<int>? version,
    Expression<DateTime>? acceptedAtUtc,
    Expression<DateTime>? sealedAtUtc,
    Expression<bool>? stopped,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (tripId != null) 'trip_id': tripId,
      if (version != null) 'version': version,
      if (acceptedAtUtc != null) 'accepted_at_utc': acceptedAtUtc,
      if (sealedAtUtc != null) 'sealed_at_utc': sealedAtUtc,
      if (stopped != null) 'stopped': stopped,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MovementConsentRecordsCompanion copyWith({
    Value<String>? tripId,
    Value<int>? version,
    Value<DateTime>? acceptedAtUtc,
    Value<DateTime?>? sealedAtUtc,
    Value<bool>? stopped,
    Value<int>? rowid,
  }) {
    return MovementConsentRecordsCompanion(
      tripId: tripId ?? this.tripId,
      version: version ?? this.version,
      acceptedAtUtc: acceptedAtUtc ?? this.acceptedAtUtc,
      sealedAtUtc: sealedAtUtc ?? this.sealedAtUtc,
      stopped: stopped ?? this.stopped,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (tripId.present) {
      map['trip_id'] = Variable<String>(tripId.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (acceptedAtUtc.present) {
      map['accepted_at_utc'] = Variable<DateTime>(acceptedAtUtc.value);
    }
    if (sealedAtUtc.present) {
      map['sealed_at_utc'] = Variable<DateTime>(sealedAtUtc.value);
    }
    if (stopped.present) {
      map['stopped'] = Variable<bool>(stopped.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MovementConsentRecordsCompanion(')
          ..write('tripId: $tripId, ')
          ..write('version: $version, ')
          ..write('acceptedAtUtc: $acceptedAtUtc, ')
          ..write('sealedAtUtc: $sealedAtUtc, ')
          ..write('stopped: $stopped, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MovementSampleRecordsTable extends MovementSampleRecords
    with TableInfo<$MovementSampleRecordsTable, MovementSampleRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MovementSampleRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  @override
  late final GeneratedColumn<String> tripId = GeneratedColumn<String>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _observedAtMillisMeta = const VerificationMeta(
    'observedAtMillis',
  );
  @override
  late final GeneratedColumn<int> observedAtMillis = GeneratedColumn<int>(
    'observed_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accuracyMetersMeta = const VerificationMeta(
    'accuracyMeters',
  );
  @override
  late final GeneratedColumn<double> accuracyMeters = GeneratedColumn<double>(
    'accuracy_meters',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _simulatedMeta = const VerificationMeta(
    'simulated',
  );
  @override
  late final GeneratedColumn<bool> simulated = GeneratedColumn<bool>(
    'simulated',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("simulated" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tripId,
    observedAtMillis,
    latitude,
    longitude,
    accuracyMeters,
    simulated,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'movement_sample_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<MovementSampleRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('observed_at_millis')) {
      context.handle(
        _observedAtMillisMeta,
        observedAtMillis.isAcceptableOrUnknown(
          data['observed_at_millis']!,
          _observedAtMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_observedAtMillisMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('accuracy_meters')) {
      context.handle(
        _accuracyMetersMeta,
        accuracyMeters.isAcceptableOrUnknown(
          data['accuracy_meters']!,
          _accuracyMetersMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accuracyMetersMeta);
    }
    if (data.containsKey('simulated')) {
      context.handle(
        _simulatedMeta,
        simulated.isAcceptableOrUnknown(data['simulated']!, _simulatedMeta),
      );
    } else if (isInserting) {
      context.missing(_simulatedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {tripId, observedAtMillis},
  ];
  @override
  MovementSampleRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MovementSampleRecord(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      tripId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}trip_id'],
          )!,
      observedAtMillis:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}observed_at_millis'],
          )!,
      latitude:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}latitude'],
          )!,
      longitude:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}longitude'],
          )!,
      accuracyMeters:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}accuracy_meters'],
          )!,
      simulated:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}simulated'],
          )!,
    );
  }

  @override
  $MovementSampleRecordsTable createAlias(String alias) {
    return $MovementSampleRecordsTable(attachedDatabase, alias);
  }
}

class MovementSampleRecord extends DataClass
    implements Insertable<MovementSampleRecord> {
  final int id;
  final String tripId;
  final int observedAtMillis;
  final double latitude;
  final double longitude;
  final double accuracyMeters;
  final bool simulated;
  const MovementSampleRecord({
    required this.id,
    required this.tripId,
    required this.observedAtMillis,
    required this.latitude,
    required this.longitude,
    required this.accuracyMeters,
    required this.simulated,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['trip_id'] = Variable<String>(tripId);
    map['observed_at_millis'] = Variable<int>(observedAtMillis);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    map['accuracy_meters'] = Variable<double>(accuracyMeters);
    map['simulated'] = Variable<bool>(simulated);
    return map;
  }

  MovementSampleRecordsCompanion toCompanion(bool nullToAbsent) {
    return MovementSampleRecordsCompanion(
      id: Value(id),
      tripId: Value(tripId),
      observedAtMillis: Value(observedAtMillis),
      latitude: Value(latitude),
      longitude: Value(longitude),
      accuracyMeters: Value(accuracyMeters),
      simulated: Value(simulated),
    );
  }

  factory MovementSampleRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MovementSampleRecord(
      id: serializer.fromJson<int>(json['id']),
      tripId: serializer.fromJson<String>(json['tripId']),
      observedAtMillis: serializer.fromJson<int>(json['observedAtMillis']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      accuracyMeters: serializer.fromJson<double>(json['accuracyMeters']),
      simulated: serializer.fromJson<bool>(json['simulated']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'tripId': serializer.toJson<String>(tripId),
      'observedAtMillis': serializer.toJson<int>(observedAtMillis),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'accuracyMeters': serializer.toJson<double>(accuracyMeters),
      'simulated': serializer.toJson<bool>(simulated),
    };
  }

  MovementSampleRecord copyWith({
    int? id,
    String? tripId,
    int? observedAtMillis,
    double? latitude,
    double? longitude,
    double? accuracyMeters,
    bool? simulated,
  }) => MovementSampleRecord(
    id: id ?? this.id,
    tripId: tripId ?? this.tripId,
    observedAtMillis: observedAtMillis ?? this.observedAtMillis,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    accuracyMeters: accuracyMeters ?? this.accuracyMeters,
    simulated: simulated ?? this.simulated,
  );
  MovementSampleRecord copyWithCompanion(MovementSampleRecordsCompanion data) {
    return MovementSampleRecord(
      id: data.id.present ? data.id.value : this.id,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      observedAtMillis:
          data.observedAtMillis.present
              ? data.observedAtMillis.value
              : this.observedAtMillis,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      accuracyMeters:
          data.accuracyMeters.present
              ? data.accuracyMeters.value
              : this.accuracyMeters,
      simulated: data.simulated.present ? data.simulated.value : this.simulated,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MovementSampleRecord(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('observedAtMillis: $observedAtMillis, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('accuracyMeters: $accuracyMeters, ')
          ..write('simulated: $simulated')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tripId,
    observedAtMillis,
    latitude,
    longitude,
    accuracyMeters,
    simulated,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MovementSampleRecord &&
          other.id == this.id &&
          other.tripId == this.tripId &&
          other.observedAtMillis == this.observedAtMillis &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.accuracyMeters == this.accuracyMeters &&
          other.simulated == this.simulated);
}

class MovementSampleRecordsCompanion
    extends UpdateCompanion<MovementSampleRecord> {
  final Value<int> id;
  final Value<String> tripId;
  final Value<int> observedAtMillis;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<double> accuracyMeters;
  final Value<bool> simulated;
  const MovementSampleRecordsCompanion({
    this.id = const Value.absent(),
    this.tripId = const Value.absent(),
    this.observedAtMillis = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.accuracyMeters = const Value.absent(),
    this.simulated = const Value.absent(),
  });
  MovementSampleRecordsCompanion.insert({
    this.id = const Value.absent(),
    required String tripId,
    required int observedAtMillis,
    required double latitude,
    required double longitude,
    required double accuracyMeters,
    required bool simulated,
  }) : tripId = Value(tripId),
       observedAtMillis = Value(observedAtMillis),
       latitude = Value(latitude),
       longitude = Value(longitude),
       accuracyMeters = Value(accuracyMeters),
       simulated = Value(simulated);
  static Insertable<MovementSampleRecord> custom({
    Expression<int>? id,
    Expression<String>? tripId,
    Expression<int>? observedAtMillis,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<double>? accuracyMeters,
    Expression<bool>? simulated,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tripId != null) 'trip_id': tripId,
      if (observedAtMillis != null) 'observed_at_millis': observedAtMillis,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (accuracyMeters != null) 'accuracy_meters': accuracyMeters,
      if (simulated != null) 'simulated': simulated,
    });
  }

  MovementSampleRecordsCompanion copyWith({
    Value<int>? id,
    Value<String>? tripId,
    Value<int>? observedAtMillis,
    Value<double>? latitude,
    Value<double>? longitude,
    Value<double>? accuracyMeters,
    Value<bool>? simulated,
  }) {
    return MovementSampleRecordsCompanion(
      id: id ?? this.id,
      tripId: tripId ?? this.tripId,
      observedAtMillis: observedAtMillis ?? this.observedAtMillis,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      accuracyMeters: accuracyMeters ?? this.accuracyMeters,
      simulated: simulated ?? this.simulated,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<String>(tripId.value);
    }
    if (observedAtMillis.present) {
      map['observed_at_millis'] = Variable<int>(observedAtMillis.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (accuracyMeters.present) {
      map['accuracy_meters'] = Variable<double>(accuracyMeters.value);
    }
    if (simulated.present) {
      map['simulated'] = Variable<bool>(simulated.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MovementSampleRecordsCompanion(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('observedAtMillis: $observedAtMillis, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('accuracyMeters: $accuracyMeters, ')
          ..write('simulated: $simulated')
          ..write(')'))
        .toString();
  }
}

class $MemoryDraftRecordsTable extends MemoryDraftRecords
    with TableInfo<$MemoryDraftRecordsTable, MemoryDraftRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MemoryDraftRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  @override
  late final GeneratedColumn<String> tripId = GeneratedColumn<String>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pendingTokenMeta = const VerificationMeta(
    'pendingToken',
  );
  @override
  late final GeneratedColumn<String> pendingToken = GeneratedColumn<String>(
    'pending_token',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _batchIdMeta = const VerificationMeta(
    'batchId',
  );
  @override
  late final GeneratedColumn<String> batchId = GeneratedColumn<String>(
    'batch_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _selectionJsonMeta = const VerificationMeta(
    'selectionJson',
  );
  @override
  late final GeneratedColumn<String> selectionJson = GeneratedColumn<String>(
    'selection_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _includeMovementMeta = const VerificationMeta(
    'includeMovement',
  );
  @override
  late final GeneratedColumn<bool> includeMovement = GeneratedColumn<bool>(
    'include_movement',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("include_movement" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _accessMeta = const VerificationMeta('access');
  @override
  late final GeneratedColumn<String> access = GeneratedColumn<String>(
    'access',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _examinedMeta = const VerificationMeta(
    'examined',
  );
  @override
  late final GeneratedColumn<int> examined = GeneratedColumn<int>(
    'examined',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _availableMeta = const VerificationMeta(
    'available',
  );
  @override
  late final GeneratedColumn<int> available = GeneratedColumn<int>(
    'available',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _partialMeta = const VerificationMeta(
    'partial',
  );
  @override
  late final GeneratedColumn<bool> partial = GeneratedColumn<bool>(
    'partial',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("partial" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _preparedAtUtcMeta = const VerificationMeta(
    'preparedAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> preparedAtUtc =
      GeneratedColumn<DateTime>(
        'prepared_at_utc',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    tripId,
    pendingToken,
    batchId,
    selectionJson,
    includeMovement,
    access,
    examined,
    available,
    partial,
    preparedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'memory_draft_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<MemoryDraftRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('pending_token')) {
      context.handle(
        _pendingTokenMeta,
        pendingToken.isAcceptableOrUnknown(
          data['pending_token']!,
          _pendingTokenMeta,
        ),
      );
    }
    if (data.containsKey('batch_id')) {
      context.handle(
        _batchIdMeta,
        batchId.isAcceptableOrUnknown(data['batch_id']!, _batchIdMeta),
      );
    }
    if (data.containsKey('selection_json')) {
      context.handle(
        _selectionJsonMeta,
        selectionJson.isAcceptableOrUnknown(
          data['selection_json']!,
          _selectionJsonMeta,
        ),
      );
    }
    if (data.containsKey('include_movement')) {
      context.handle(
        _includeMovementMeta,
        includeMovement.isAcceptableOrUnknown(
          data['include_movement']!,
          _includeMovementMeta,
        ),
      );
    }
    if (data.containsKey('access')) {
      context.handle(
        _accessMeta,
        access.isAcceptableOrUnknown(data['access']!, _accessMeta),
      );
    }
    if (data.containsKey('examined')) {
      context.handle(
        _examinedMeta,
        examined.isAcceptableOrUnknown(data['examined']!, _examinedMeta),
      );
    }
    if (data.containsKey('available')) {
      context.handle(
        _availableMeta,
        available.isAcceptableOrUnknown(data['available']!, _availableMeta),
      );
    }
    if (data.containsKey('partial')) {
      context.handle(
        _partialMeta,
        partial.isAcceptableOrUnknown(data['partial']!, _partialMeta),
      );
    }
    if (data.containsKey('prepared_at_utc')) {
      context.handle(
        _preparedAtUtcMeta,
        preparedAtUtc.isAcceptableOrUnknown(
          data['prepared_at_utc']!,
          _preparedAtUtcMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {tripId};
  @override
  MemoryDraftRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MemoryDraftRecord(
      tripId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}trip_id'],
          )!,
      pendingToken: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pending_token'],
      ),
      batchId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch_id'],
      ),
      selectionJson:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}selection_json'],
          )!,
      includeMovement:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}include_movement'],
          )!,
      access:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}access'],
          )!,
      examined:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}examined'],
          )!,
      available:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}available'],
          )!,
      partial:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}partial'],
          )!,
      preparedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}prepared_at_utc'],
      ),
    );
  }

  @override
  $MemoryDraftRecordsTable createAlias(String alias) {
    return $MemoryDraftRecordsTable(attachedDatabase, alias);
  }
}

class MemoryDraftRecord extends DataClass
    implements Insertable<MemoryDraftRecord> {
  final String tripId;
  final String? pendingToken;
  final String? batchId;
  final String selectionJson;
  final bool includeMovement;
  final String access;
  final int examined;
  final int available;
  final bool partial;
  final DateTime? preparedAtUtc;
  const MemoryDraftRecord({
    required this.tripId,
    this.pendingToken,
    this.batchId,
    required this.selectionJson,
    required this.includeMovement,
    required this.access,
    required this.examined,
    required this.available,
    required this.partial,
    this.preparedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['trip_id'] = Variable<String>(tripId);
    if (!nullToAbsent || pendingToken != null) {
      map['pending_token'] = Variable<String>(pendingToken);
    }
    if (!nullToAbsent || batchId != null) {
      map['batch_id'] = Variable<String>(batchId);
    }
    map['selection_json'] = Variable<String>(selectionJson);
    map['include_movement'] = Variable<bool>(includeMovement);
    map['access'] = Variable<String>(access);
    map['examined'] = Variable<int>(examined);
    map['available'] = Variable<int>(available);
    map['partial'] = Variable<bool>(partial);
    if (!nullToAbsent || preparedAtUtc != null) {
      map['prepared_at_utc'] = Variable<DateTime>(preparedAtUtc);
    }
    return map;
  }

  MemoryDraftRecordsCompanion toCompanion(bool nullToAbsent) {
    return MemoryDraftRecordsCompanion(
      tripId: Value(tripId),
      pendingToken:
          pendingToken == null && nullToAbsent
              ? const Value.absent()
              : Value(pendingToken),
      batchId:
          batchId == null && nullToAbsent
              ? const Value.absent()
              : Value(batchId),
      selectionJson: Value(selectionJson),
      includeMovement: Value(includeMovement),
      access: Value(access),
      examined: Value(examined),
      available: Value(available),
      partial: Value(partial),
      preparedAtUtc:
          preparedAtUtc == null && nullToAbsent
              ? const Value.absent()
              : Value(preparedAtUtc),
    );
  }

  factory MemoryDraftRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MemoryDraftRecord(
      tripId: serializer.fromJson<String>(json['tripId']),
      pendingToken: serializer.fromJson<String?>(json['pendingToken']),
      batchId: serializer.fromJson<String?>(json['batchId']),
      selectionJson: serializer.fromJson<String>(json['selectionJson']),
      includeMovement: serializer.fromJson<bool>(json['includeMovement']),
      access: serializer.fromJson<String>(json['access']),
      examined: serializer.fromJson<int>(json['examined']),
      available: serializer.fromJson<int>(json['available']),
      partial: serializer.fromJson<bool>(json['partial']),
      preparedAtUtc: serializer.fromJson<DateTime?>(json['preparedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'tripId': serializer.toJson<String>(tripId),
      'pendingToken': serializer.toJson<String?>(pendingToken),
      'batchId': serializer.toJson<String?>(batchId),
      'selectionJson': serializer.toJson<String>(selectionJson),
      'includeMovement': serializer.toJson<bool>(includeMovement),
      'access': serializer.toJson<String>(access),
      'examined': serializer.toJson<int>(examined),
      'available': serializer.toJson<int>(available),
      'partial': serializer.toJson<bool>(partial),
      'preparedAtUtc': serializer.toJson<DateTime?>(preparedAtUtc),
    };
  }

  MemoryDraftRecord copyWith({
    String? tripId,
    Value<String?> pendingToken = const Value.absent(),
    Value<String?> batchId = const Value.absent(),
    String? selectionJson,
    bool? includeMovement,
    String? access,
    int? examined,
    int? available,
    bool? partial,
    Value<DateTime?> preparedAtUtc = const Value.absent(),
  }) => MemoryDraftRecord(
    tripId: tripId ?? this.tripId,
    pendingToken: pendingToken.present ? pendingToken.value : this.pendingToken,
    batchId: batchId.present ? batchId.value : this.batchId,
    selectionJson: selectionJson ?? this.selectionJson,
    includeMovement: includeMovement ?? this.includeMovement,
    access: access ?? this.access,
    examined: examined ?? this.examined,
    available: available ?? this.available,
    partial: partial ?? this.partial,
    preparedAtUtc:
        preparedAtUtc.present ? preparedAtUtc.value : this.preparedAtUtc,
  );
  MemoryDraftRecord copyWithCompanion(MemoryDraftRecordsCompanion data) {
    return MemoryDraftRecord(
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      pendingToken:
          data.pendingToken.present
              ? data.pendingToken.value
              : this.pendingToken,
      batchId: data.batchId.present ? data.batchId.value : this.batchId,
      selectionJson:
          data.selectionJson.present
              ? data.selectionJson.value
              : this.selectionJson,
      includeMovement:
          data.includeMovement.present
              ? data.includeMovement.value
              : this.includeMovement,
      access: data.access.present ? data.access.value : this.access,
      examined: data.examined.present ? data.examined.value : this.examined,
      available: data.available.present ? data.available.value : this.available,
      partial: data.partial.present ? data.partial.value : this.partial,
      preparedAtUtc:
          data.preparedAtUtc.present
              ? data.preparedAtUtc.value
              : this.preparedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MemoryDraftRecord(')
          ..write('tripId: $tripId, ')
          ..write('pendingToken: $pendingToken, ')
          ..write('batchId: $batchId, ')
          ..write('selectionJson: $selectionJson, ')
          ..write('includeMovement: $includeMovement, ')
          ..write('access: $access, ')
          ..write('examined: $examined, ')
          ..write('available: $available, ')
          ..write('partial: $partial, ')
          ..write('preparedAtUtc: $preparedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    tripId,
    pendingToken,
    batchId,
    selectionJson,
    includeMovement,
    access,
    examined,
    available,
    partial,
    preparedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MemoryDraftRecord &&
          other.tripId == this.tripId &&
          other.pendingToken == this.pendingToken &&
          other.batchId == this.batchId &&
          other.selectionJson == this.selectionJson &&
          other.includeMovement == this.includeMovement &&
          other.access == this.access &&
          other.examined == this.examined &&
          other.available == this.available &&
          other.partial == this.partial &&
          other.preparedAtUtc == this.preparedAtUtc);
}

class MemoryDraftRecordsCompanion extends UpdateCompanion<MemoryDraftRecord> {
  final Value<String> tripId;
  final Value<String?> pendingToken;
  final Value<String?> batchId;
  final Value<String> selectionJson;
  final Value<bool> includeMovement;
  final Value<String> access;
  final Value<int> examined;
  final Value<int> available;
  final Value<bool> partial;
  final Value<DateTime?> preparedAtUtc;
  final Value<int> rowid;
  const MemoryDraftRecordsCompanion({
    this.tripId = const Value.absent(),
    this.pendingToken = const Value.absent(),
    this.batchId = const Value.absent(),
    this.selectionJson = const Value.absent(),
    this.includeMovement = const Value.absent(),
    this.access = const Value.absent(),
    this.examined = const Value.absent(),
    this.available = const Value.absent(),
    this.partial = const Value.absent(),
    this.preparedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MemoryDraftRecordsCompanion.insert({
    required String tripId,
    this.pendingToken = const Value.absent(),
    this.batchId = const Value.absent(),
    this.selectionJson = const Value.absent(),
    this.includeMovement = const Value.absent(),
    this.access = const Value.absent(),
    this.examined = const Value.absent(),
    this.available = const Value.absent(),
    this.partial = const Value.absent(),
    this.preparedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : tripId = Value(tripId);
  static Insertable<MemoryDraftRecord> custom({
    Expression<String>? tripId,
    Expression<String>? pendingToken,
    Expression<String>? batchId,
    Expression<String>? selectionJson,
    Expression<bool>? includeMovement,
    Expression<String>? access,
    Expression<int>? examined,
    Expression<int>? available,
    Expression<bool>? partial,
    Expression<DateTime>? preparedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (tripId != null) 'trip_id': tripId,
      if (pendingToken != null) 'pending_token': pendingToken,
      if (batchId != null) 'batch_id': batchId,
      if (selectionJson != null) 'selection_json': selectionJson,
      if (includeMovement != null) 'include_movement': includeMovement,
      if (access != null) 'access': access,
      if (examined != null) 'examined': examined,
      if (available != null) 'available': available,
      if (partial != null) 'partial': partial,
      if (preparedAtUtc != null) 'prepared_at_utc': preparedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MemoryDraftRecordsCompanion copyWith({
    Value<String>? tripId,
    Value<String?>? pendingToken,
    Value<String?>? batchId,
    Value<String>? selectionJson,
    Value<bool>? includeMovement,
    Value<String>? access,
    Value<int>? examined,
    Value<int>? available,
    Value<bool>? partial,
    Value<DateTime?>? preparedAtUtc,
    Value<int>? rowid,
  }) {
    return MemoryDraftRecordsCompanion(
      tripId: tripId ?? this.tripId,
      pendingToken: pendingToken ?? this.pendingToken,
      batchId: batchId ?? this.batchId,
      selectionJson: selectionJson ?? this.selectionJson,
      includeMovement: includeMovement ?? this.includeMovement,
      access: access ?? this.access,
      examined: examined ?? this.examined,
      available: available ?? this.available,
      partial: partial ?? this.partial,
      preparedAtUtc: preparedAtUtc ?? this.preparedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (tripId.present) {
      map['trip_id'] = Variable<String>(tripId.value);
    }
    if (pendingToken.present) {
      map['pending_token'] = Variable<String>(pendingToken.value);
    }
    if (batchId.present) {
      map['batch_id'] = Variable<String>(batchId.value);
    }
    if (selectionJson.present) {
      map['selection_json'] = Variable<String>(selectionJson.value);
    }
    if (includeMovement.present) {
      map['include_movement'] = Variable<bool>(includeMovement.value);
    }
    if (access.present) {
      map['access'] = Variable<String>(access.value);
    }
    if (examined.present) {
      map['examined'] = Variable<int>(examined.value);
    }
    if (available.present) {
      map['available'] = Variable<int>(available.value);
    }
    if (partial.present) {
      map['partial'] = Variable<bool>(partial.value);
    }
    if (preparedAtUtc.present) {
      map['prepared_at_utc'] = Variable<DateTime>(preparedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MemoryDraftRecordsCompanion(')
          ..write('tripId: $tripId, ')
          ..write('pendingToken: $pendingToken, ')
          ..write('batchId: $batchId, ')
          ..write('selectionJson: $selectionJson, ')
          ..write('includeMovement: $includeMovement, ')
          ..write('access: $access, ')
          ..write('examined: $examined, ')
          ..write('available: $available, ')
          ..write('partial: $partial, ')
          ..write('preparedAtUtc: $preparedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MemoryCleanupRecordsTable extends MemoryCleanupRecords
    with TableInfo<$MemoryCleanupRecordsTable, MemoryCleanupRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MemoryCleanupRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _relativePathMeta = const VerificationMeta(
    'relativePath',
  );
  @override
  late final GeneratedColumn<String> relativePath = GeneratedColumn<String>(
    'relative_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('obsolete'),
  );
  @override
  List<GeneratedColumn> get $columns => [relativePath, state];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'memory_cleanup_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<MemoryCleanupRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('relative_path')) {
      context.handle(
        _relativePathMeta,
        relativePath.isAcceptableOrUnknown(
          data['relative_path']!,
          _relativePathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_relativePathMeta);
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {relativePath};
  @override
  MemoryCleanupRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MemoryCleanupRecord(
      relativePath:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}relative_path'],
          )!,
      state:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}state'],
          )!,
    );
  }

  @override
  $MemoryCleanupRecordsTable createAlias(String alias) {
    return $MemoryCleanupRecordsTable(attachedDatabase, alias);
  }
}

class MemoryCleanupRecord extends DataClass
    implements Insertable<MemoryCleanupRecord> {
  final String relativePath;
  final String state;
  const MemoryCleanupRecord({required this.relativePath, required this.state});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['relative_path'] = Variable<String>(relativePath);
    map['state'] = Variable<String>(state);
    return map;
  }

  MemoryCleanupRecordsCompanion toCompanion(bool nullToAbsent) {
    return MemoryCleanupRecordsCompanion(
      relativePath: Value(relativePath),
      state: Value(state),
    );
  }

  factory MemoryCleanupRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MemoryCleanupRecord(
      relativePath: serializer.fromJson<String>(json['relativePath']),
      state: serializer.fromJson<String>(json['state']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'relativePath': serializer.toJson<String>(relativePath),
      'state': serializer.toJson<String>(state),
    };
  }

  MemoryCleanupRecord copyWith({String? relativePath, String? state}) =>
      MemoryCleanupRecord(
        relativePath: relativePath ?? this.relativePath,
        state: state ?? this.state,
      );
  MemoryCleanupRecord copyWithCompanion(MemoryCleanupRecordsCompanion data) {
    return MemoryCleanupRecord(
      relativePath:
          data.relativePath.present
              ? data.relativePath.value
              : this.relativePath,
      state: data.state.present ? data.state.value : this.state,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MemoryCleanupRecord(')
          ..write('relativePath: $relativePath, ')
          ..write('state: $state')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(relativePath, state);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MemoryCleanupRecord &&
          other.relativePath == this.relativePath &&
          other.state == this.state);
}

class MemoryCleanupRecordsCompanion
    extends UpdateCompanion<MemoryCleanupRecord> {
  final Value<String> relativePath;
  final Value<String> state;
  final Value<int> rowid;
  const MemoryCleanupRecordsCompanion({
    this.relativePath = const Value.absent(),
    this.state = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MemoryCleanupRecordsCompanion.insert({
    required String relativePath,
    this.state = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : relativePath = Value(relativePath);
  static Insertable<MemoryCleanupRecord> custom({
    Expression<String>? relativePath,
    Expression<String>? state,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (relativePath != null) 'relative_path': relativePath,
      if (state != null) 'state': state,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MemoryCleanupRecordsCompanion copyWith({
    Value<String>? relativePath,
    Value<String>? state,
    Value<int>? rowid,
  }) {
    return MemoryCleanupRecordsCompanion(
      relativePath: relativePath ?? this.relativePath,
      state: state ?? this.state,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (relativePath.present) {
      map['relative_path'] = Variable<String>(relativePath.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MemoryCleanupRecordsCompanion(')
          ..write('relativePath: $relativePath, ')
          ..write('state: $state, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$DearTripDatabase extends GeneratedDatabase {
  _$DearTripDatabase(QueryExecutor e) : super(e);
  $DearTripDatabaseManager get managers => $DearTripDatabaseManager(this);
  late final $TripRecordsTable tripRecords = $TripRecordsTable(this);
  late final $OpeningNotificationRecordsTable openingNotificationRecords =
      $OpeningNotificationRecordsTable(this);
  late final $NotificationSettingsRecordsTable notificationSettingsRecords =
      $NotificationSettingsRecordsTable(this);
  late final $MovementConsentRecordsTable movementConsentRecords =
      $MovementConsentRecordsTable(this);
  late final $MovementSampleRecordsTable movementSampleRecords =
      $MovementSampleRecordsTable(this);
  late final $MemoryDraftRecordsTable memoryDraftRecords =
      $MemoryDraftRecordsTable(this);
  late final $MemoryCleanupRecordsTable memoryCleanupRecords =
      $MemoryCleanupRecordsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    tripRecords,
    openingNotificationRecords,
    notificationSettingsRecords,
    movementConsentRecords,
    movementSampleRecords,
    memoryDraftRecords,
    memoryCleanupRecords,
  ];
}

typedef $$TripRecordsTableCreateCompanionBuilder =
    TripRecordsCompanion Function({
      required String id,
      required String destination,
      Value<String?> countryCode,
      Value<String?> countryName,
      Value<int?> cityGeonameId,
      Value<String?> cityName,
      Value<double?> cityLatitude,
      Value<double?> cityLongitude,
      required DateTime startDate,
      required DateTime endDate,
      required String timezoneId,
      required DateTime unlockAtUtc,
      required String replyLocale,
      required String letterBody,
      required String status,
      required DateTime createdAtUtc,
      required DateTime updatedAtUtc,
      Value<bool> notificationEnabled,
      Value<DateTime?> openedAtUtc,
      Value<int> rowid,
    });
typedef $$TripRecordsTableUpdateCompanionBuilder =
    TripRecordsCompanion Function({
      Value<String> id,
      Value<String> destination,
      Value<String?> countryCode,
      Value<String?> countryName,
      Value<int?> cityGeonameId,
      Value<String?> cityName,
      Value<double?> cityLatitude,
      Value<double?> cityLongitude,
      Value<DateTime> startDate,
      Value<DateTime> endDate,
      Value<String> timezoneId,
      Value<DateTime> unlockAtUtc,
      Value<String> replyLocale,
      Value<String> letterBody,
      Value<String> status,
      Value<DateTime> createdAtUtc,
      Value<DateTime> updatedAtUtc,
      Value<bool> notificationEnabled,
      Value<DateTime?> openedAtUtc,
      Value<int> rowid,
    });

class $$TripRecordsTableFilterComposer
    extends Composer<_$DearTripDatabase, $TripRecordsTable> {
  $$TripRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get destination => $composableBuilder(
    column: $table.destination,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get countryName => $composableBuilder(
    column: $table.countryName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cityGeonameId => $composableBuilder(
    column: $table.cityGeonameId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cityName => $composableBuilder(
    column: $table.cityName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cityLatitude => $composableBuilder(
    column: $table.cityLatitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cityLongitude => $composableBuilder(
    column: $table.cityLongitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timezoneId => $composableBuilder(
    column: $table.timezoneId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get unlockAtUtc => $composableBuilder(
    column: $table.unlockAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get replyLocale => $composableBuilder(
    column: $table.replyLocale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get letterBody => $composableBuilder(
    column: $table.letterBody,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notificationEnabled => $composableBuilder(
    column: $table.notificationEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get openedAtUtc => $composableBuilder(
    column: $table.openedAtUtc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TripRecordsTableOrderingComposer
    extends Composer<_$DearTripDatabase, $TripRecordsTable> {
  $$TripRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get destination => $composableBuilder(
    column: $table.destination,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get countryName => $composableBuilder(
    column: $table.countryName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cityGeonameId => $composableBuilder(
    column: $table.cityGeonameId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cityName => $composableBuilder(
    column: $table.cityName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cityLatitude => $composableBuilder(
    column: $table.cityLatitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cityLongitude => $composableBuilder(
    column: $table.cityLongitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timezoneId => $composableBuilder(
    column: $table.timezoneId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get unlockAtUtc => $composableBuilder(
    column: $table.unlockAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get replyLocale => $composableBuilder(
    column: $table.replyLocale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get letterBody => $composableBuilder(
    column: $table.letterBody,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notificationEnabled => $composableBuilder(
    column: $table.notificationEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get openedAtUtc => $composableBuilder(
    column: $table.openedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TripRecordsTableAnnotationComposer
    extends Composer<_$DearTripDatabase, $TripRecordsTable> {
  $$TripRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get destination => $composableBuilder(
    column: $table.destination,
    builder: (column) => column,
  );

  GeneratedColumn<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get countryName => $composableBuilder(
    column: $table.countryName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cityGeonameId => $composableBuilder(
    column: $table.cityGeonameId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cityName =>
      $composableBuilder(column: $table.cityName, builder: (column) => column);

  GeneratedColumn<double> get cityLatitude => $composableBuilder(
    column: $table.cityLatitude,
    builder: (column) => column,
  );

  GeneratedColumn<double> get cityLongitude => $composableBuilder(
    column: $table.cityLongitude,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get timezoneId => $composableBuilder(
    column: $table.timezoneId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get unlockAtUtc => $composableBuilder(
    column: $table.unlockAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get replyLocale => $composableBuilder(
    column: $table.replyLocale,
    builder: (column) => column,
  );

  GeneratedColumn<String> get letterBody => $composableBuilder(
    column: $table.letterBody,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notificationEnabled => $composableBuilder(
    column: $table.notificationEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get openedAtUtc => $composableBuilder(
    column: $table.openedAtUtc,
    builder: (column) => column,
  );
}

class $$TripRecordsTableTableManager
    extends
        RootTableManager<
          _$DearTripDatabase,
          $TripRecordsTable,
          TripRecord,
          $$TripRecordsTableFilterComposer,
          $$TripRecordsTableOrderingComposer,
          $$TripRecordsTableAnnotationComposer,
          $$TripRecordsTableCreateCompanionBuilder,
          $$TripRecordsTableUpdateCompanionBuilder,
          (
            TripRecord,
            BaseReferences<_$DearTripDatabase, $TripRecordsTable, TripRecord>,
          ),
          TripRecord,
          PrefetchHooks Function()
        > {
  $$TripRecordsTableTableManager(_$DearTripDatabase db, $TripRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$TripRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$TripRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () =>
                  $$TripRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> destination = const Value.absent(),
                Value<String?> countryCode = const Value.absent(),
                Value<String?> countryName = const Value.absent(),
                Value<int?> cityGeonameId = const Value.absent(),
                Value<String?> cityName = const Value.absent(),
                Value<double?> cityLatitude = const Value.absent(),
                Value<double?> cityLongitude = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime> endDate = const Value.absent(),
                Value<String> timezoneId = const Value.absent(),
                Value<DateTime> unlockAtUtc = const Value.absent(),
                Value<String> replyLocale = const Value.absent(),
                Value<String> letterBody = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAtUtc = const Value.absent(),
                Value<DateTime> updatedAtUtc = const Value.absent(),
                Value<bool> notificationEnabled = const Value.absent(),
                Value<DateTime?> openedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TripRecordsCompanion(
                id: id,
                destination: destination,
                countryCode: countryCode,
                countryName: countryName,
                cityGeonameId: cityGeonameId,
                cityName: cityName,
                cityLatitude: cityLatitude,
                cityLongitude: cityLongitude,
                startDate: startDate,
                endDate: endDate,
                timezoneId: timezoneId,
                unlockAtUtc: unlockAtUtc,
                replyLocale: replyLocale,
                letterBody: letterBody,
                status: status,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                notificationEnabled: notificationEnabled,
                openedAtUtc: openedAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String destination,
                Value<String?> countryCode = const Value.absent(),
                Value<String?> countryName = const Value.absent(),
                Value<int?> cityGeonameId = const Value.absent(),
                Value<String?> cityName = const Value.absent(),
                Value<double?> cityLatitude = const Value.absent(),
                Value<double?> cityLongitude = const Value.absent(),
                required DateTime startDate,
                required DateTime endDate,
                required String timezoneId,
                required DateTime unlockAtUtc,
                required String replyLocale,
                required String letterBody,
                required String status,
                required DateTime createdAtUtc,
                required DateTime updatedAtUtc,
                Value<bool> notificationEnabled = const Value.absent(),
                Value<DateTime?> openedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TripRecordsCompanion.insert(
                id: id,
                destination: destination,
                countryCode: countryCode,
                countryName: countryName,
                cityGeonameId: cityGeonameId,
                cityName: cityName,
                cityLatitude: cityLatitude,
                cityLongitude: cityLongitude,
                startDate: startDate,
                endDate: endDate,
                timezoneId: timezoneId,
                unlockAtUtc: unlockAtUtc,
                replyLocale: replyLocale,
                letterBody: letterBody,
                status: status,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                notificationEnabled: notificationEnabled,
                openedAtUtc: openedAtUtc,
                rowid: rowid,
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

typedef $$TripRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$DearTripDatabase,
      $TripRecordsTable,
      TripRecord,
      $$TripRecordsTableFilterComposer,
      $$TripRecordsTableOrderingComposer,
      $$TripRecordsTableAnnotationComposer,
      $$TripRecordsTableCreateCompanionBuilder,
      $$TripRecordsTableUpdateCompanionBuilder,
      (
        TripRecord,
        BaseReferences<_$DearTripDatabase, $TripRecordsTable, TripRecord>,
      ),
      TripRecord,
      PrefetchHooks Function()
    >;
typedef $$OpeningNotificationRecordsTableCreateCompanionBuilder =
    OpeningNotificationRecordsCompanion Function({
      Value<int> id,
      required String tripId,
      required DateTime targetUtc,
      Value<String> state,
      Value<String> contentKey,
    });
typedef $$OpeningNotificationRecordsTableUpdateCompanionBuilder =
    OpeningNotificationRecordsCompanion Function({
      Value<int> id,
      Value<String> tripId,
      Value<DateTime> targetUtc,
      Value<String> state,
      Value<String> contentKey,
    });

class $$OpeningNotificationRecordsTableFilterComposer
    extends Composer<_$DearTripDatabase, $OpeningNotificationRecordsTable> {
  $$OpeningNotificationRecordsTableFilterComposer({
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

  ColumnFilters<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get targetUtc => $composableBuilder(
    column: $table.targetUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contentKey => $composableBuilder(
    column: $table.contentKey,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OpeningNotificationRecordsTableOrderingComposer
    extends Composer<_$DearTripDatabase, $OpeningNotificationRecordsTable> {
  $$OpeningNotificationRecordsTableOrderingComposer({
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

  ColumnOrderings<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get targetUtc => $composableBuilder(
    column: $table.targetUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contentKey => $composableBuilder(
    column: $table.contentKey,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OpeningNotificationRecordsTableAnnotationComposer
    extends Composer<_$DearTripDatabase, $OpeningNotificationRecordsTable> {
  $$OpeningNotificationRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => column);

  GeneratedColumn<DateTime> get targetUtc =>
      $composableBuilder(column: $table.targetUtc, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<String> get contentKey => $composableBuilder(
    column: $table.contentKey,
    builder: (column) => column,
  );
}

class $$OpeningNotificationRecordsTableTableManager
    extends
        RootTableManager<
          _$DearTripDatabase,
          $OpeningNotificationRecordsTable,
          OpeningNotificationRecord,
          $$OpeningNotificationRecordsTableFilterComposer,
          $$OpeningNotificationRecordsTableOrderingComposer,
          $$OpeningNotificationRecordsTableAnnotationComposer,
          $$OpeningNotificationRecordsTableCreateCompanionBuilder,
          $$OpeningNotificationRecordsTableUpdateCompanionBuilder,
          (
            OpeningNotificationRecord,
            BaseReferences<
              _$DearTripDatabase,
              $OpeningNotificationRecordsTable,
              OpeningNotificationRecord
            >,
          ),
          OpeningNotificationRecord,
          PrefetchHooks Function()
        > {
  $$OpeningNotificationRecordsTableTableManager(
    _$DearTripDatabase db,
    $OpeningNotificationRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$OpeningNotificationRecordsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$OpeningNotificationRecordsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$OpeningNotificationRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> tripId = const Value.absent(),
                Value<DateTime> targetUtc = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<String> contentKey = const Value.absent(),
              }) => OpeningNotificationRecordsCompanion(
                id: id,
                tripId: tripId,
                targetUtc: targetUtc,
                state: state,
                contentKey: contentKey,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String tripId,
                required DateTime targetUtc,
                Value<String> state = const Value.absent(),
                Value<String> contentKey = const Value.absent(),
              }) => OpeningNotificationRecordsCompanion.insert(
                id: id,
                tripId: tripId,
                targetUtc: targetUtc,
                state: state,
                contentKey: contentKey,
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

typedef $$OpeningNotificationRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$DearTripDatabase,
      $OpeningNotificationRecordsTable,
      OpeningNotificationRecord,
      $$OpeningNotificationRecordsTableFilterComposer,
      $$OpeningNotificationRecordsTableOrderingComposer,
      $$OpeningNotificationRecordsTableAnnotationComposer,
      $$OpeningNotificationRecordsTableCreateCompanionBuilder,
      $$OpeningNotificationRecordsTableUpdateCompanionBuilder,
      (
        OpeningNotificationRecord,
        BaseReferences<
          _$DearTripDatabase,
          $OpeningNotificationRecordsTable,
          OpeningNotificationRecord
        >,
      ),
      OpeningNotificationRecord,
      PrefetchHooks Function()
    >;
typedef $$NotificationSettingsRecordsTableCreateCompanionBuilder =
    NotificationSettingsRecordsCompanion Function({
      Value<int> id,
      Value<bool> startupPrompted,
      Value<bool> enabled,
      Value<bool> hideDestination,
    });
typedef $$NotificationSettingsRecordsTableUpdateCompanionBuilder =
    NotificationSettingsRecordsCompanion Function({
      Value<int> id,
      Value<bool> startupPrompted,
      Value<bool> enabled,
      Value<bool> hideDestination,
    });

class $$NotificationSettingsRecordsTableFilterComposer
    extends Composer<_$DearTripDatabase, $NotificationSettingsRecordsTable> {
  $$NotificationSettingsRecordsTableFilterComposer({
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

  ColumnFilters<bool> get startupPrompted => $composableBuilder(
    column: $table.startupPrompted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hideDestination => $composableBuilder(
    column: $table.hideDestination,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NotificationSettingsRecordsTableOrderingComposer
    extends Composer<_$DearTripDatabase, $NotificationSettingsRecordsTable> {
  $$NotificationSettingsRecordsTableOrderingComposer({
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

  ColumnOrderings<bool> get startupPrompted => $composableBuilder(
    column: $table.startupPrompted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hideDestination => $composableBuilder(
    column: $table.hideDestination,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NotificationSettingsRecordsTableAnnotationComposer
    extends Composer<_$DearTripDatabase, $NotificationSettingsRecordsTable> {
  $$NotificationSettingsRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get startupPrompted => $composableBuilder(
    column: $table.startupPrompted,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<bool> get hideDestination => $composableBuilder(
    column: $table.hideDestination,
    builder: (column) => column,
  );
}

class $$NotificationSettingsRecordsTableTableManager
    extends
        RootTableManager<
          _$DearTripDatabase,
          $NotificationSettingsRecordsTable,
          NotificationSettingsRecord,
          $$NotificationSettingsRecordsTableFilterComposer,
          $$NotificationSettingsRecordsTableOrderingComposer,
          $$NotificationSettingsRecordsTableAnnotationComposer,
          $$NotificationSettingsRecordsTableCreateCompanionBuilder,
          $$NotificationSettingsRecordsTableUpdateCompanionBuilder,
          (
            NotificationSettingsRecord,
            BaseReferences<
              _$DearTripDatabase,
              $NotificationSettingsRecordsTable,
              NotificationSettingsRecord
            >,
          ),
          NotificationSettingsRecord,
          PrefetchHooks Function()
        > {
  $$NotificationSettingsRecordsTableTableManager(
    _$DearTripDatabase db,
    $NotificationSettingsRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$NotificationSettingsRecordsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$NotificationSettingsRecordsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$NotificationSettingsRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> startupPrompted = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<bool> hideDestination = const Value.absent(),
              }) => NotificationSettingsRecordsCompanion(
                id: id,
                startupPrompted: startupPrompted,
                enabled: enabled,
                hideDestination: hideDestination,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> startupPrompted = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<bool> hideDestination = const Value.absent(),
              }) => NotificationSettingsRecordsCompanion.insert(
                id: id,
                startupPrompted: startupPrompted,
                enabled: enabled,
                hideDestination: hideDestination,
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

typedef $$NotificationSettingsRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$DearTripDatabase,
      $NotificationSettingsRecordsTable,
      NotificationSettingsRecord,
      $$NotificationSettingsRecordsTableFilterComposer,
      $$NotificationSettingsRecordsTableOrderingComposer,
      $$NotificationSettingsRecordsTableAnnotationComposer,
      $$NotificationSettingsRecordsTableCreateCompanionBuilder,
      $$NotificationSettingsRecordsTableUpdateCompanionBuilder,
      (
        NotificationSettingsRecord,
        BaseReferences<
          _$DearTripDatabase,
          $NotificationSettingsRecordsTable,
          NotificationSettingsRecord
        >,
      ),
      NotificationSettingsRecord,
      PrefetchHooks Function()
    >;
typedef $$MovementConsentRecordsTableCreateCompanionBuilder =
    MovementConsentRecordsCompanion Function({
      required String tripId,
      required int version,
      required DateTime acceptedAtUtc,
      Value<DateTime?> sealedAtUtc,
      Value<bool> stopped,
      Value<int> rowid,
    });
typedef $$MovementConsentRecordsTableUpdateCompanionBuilder =
    MovementConsentRecordsCompanion Function({
      Value<String> tripId,
      Value<int> version,
      Value<DateTime> acceptedAtUtc,
      Value<DateTime?> sealedAtUtc,
      Value<bool> stopped,
      Value<int> rowid,
    });

class $$MovementConsentRecordsTableFilterComposer
    extends Composer<_$DearTripDatabase, $MovementConsentRecordsTable> {
  $$MovementConsentRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get acceptedAtUtc => $composableBuilder(
    column: $table.acceptedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get sealedAtUtc => $composableBuilder(
    column: $table.sealedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get stopped => $composableBuilder(
    column: $table.stopped,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MovementConsentRecordsTableOrderingComposer
    extends Composer<_$DearTripDatabase, $MovementConsentRecordsTable> {
  $$MovementConsentRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get acceptedAtUtc => $composableBuilder(
    column: $table.acceptedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get sealedAtUtc => $composableBuilder(
    column: $table.sealedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get stopped => $composableBuilder(
    column: $table.stopped,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MovementConsentRecordsTableAnnotationComposer
    extends Composer<_$DearTripDatabase, $MovementConsentRecordsTable> {
  $$MovementConsentRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<DateTime> get acceptedAtUtc => $composableBuilder(
    column: $table.acceptedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get sealedAtUtc => $composableBuilder(
    column: $table.sealedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get stopped =>
      $composableBuilder(column: $table.stopped, builder: (column) => column);
}

class $$MovementConsentRecordsTableTableManager
    extends
        RootTableManager<
          _$DearTripDatabase,
          $MovementConsentRecordsTable,
          MovementConsentRecord,
          $$MovementConsentRecordsTableFilterComposer,
          $$MovementConsentRecordsTableOrderingComposer,
          $$MovementConsentRecordsTableAnnotationComposer,
          $$MovementConsentRecordsTableCreateCompanionBuilder,
          $$MovementConsentRecordsTableUpdateCompanionBuilder,
          (
            MovementConsentRecord,
            BaseReferences<
              _$DearTripDatabase,
              $MovementConsentRecordsTable,
              MovementConsentRecord
            >,
          ),
          MovementConsentRecord,
          PrefetchHooks Function()
        > {
  $$MovementConsentRecordsTableTableManager(
    _$DearTripDatabase db,
    $MovementConsentRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$MovementConsentRecordsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$MovementConsentRecordsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$MovementConsentRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> tripId = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<DateTime> acceptedAtUtc = const Value.absent(),
                Value<DateTime?> sealedAtUtc = const Value.absent(),
                Value<bool> stopped = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MovementConsentRecordsCompanion(
                tripId: tripId,
                version: version,
                acceptedAtUtc: acceptedAtUtc,
                sealedAtUtc: sealedAtUtc,
                stopped: stopped,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String tripId,
                required int version,
                required DateTime acceptedAtUtc,
                Value<DateTime?> sealedAtUtc = const Value.absent(),
                Value<bool> stopped = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MovementConsentRecordsCompanion.insert(
                tripId: tripId,
                version: version,
                acceptedAtUtc: acceptedAtUtc,
                sealedAtUtc: sealedAtUtc,
                stopped: stopped,
                rowid: rowid,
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

typedef $$MovementConsentRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$DearTripDatabase,
      $MovementConsentRecordsTable,
      MovementConsentRecord,
      $$MovementConsentRecordsTableFilterComposer,
      $$MovementConsentRecordsTableOrderingComposer,
      $$MovementConsentRecordsTableAnnotationComposer,
      $$MovementConsentRecordsTableCreateCompanionBuilder,
      $$MovementConsentRecordsTableUpdateCompanionBuilder,
      (
        MovementConsentRecord,
        BaseReferences<
          _$DearTripDatabase,
          $MovementConsentRecordsTable,
          MovementConsentRecord
        >,
      ),
      MovementConsentRecord,
      PrefetchHooks Function()
    >;
typedef $$MovementSampleRecordsTableCreateCompanionBuilder =
    MovementSampleRecordsCompanion Function({
      Value<int> id,
      required String tripId,
      required int observedAtMillis,
      required double latitude,
      required double longitude,
      required double accuracyMeters,
      required bool simulated,
    });
typedef $$MovementSampleRecordsTableUpdateCompanionBuilder =
    MovementSampleRecordsCompanion Function({
      Value<int> id,
      Value<String> tripId,
      Value<int> observedAtMillis,
      Value<double> latitude,
      Value<double> longitude,
      Value<double> accuracyMeters,
      Value<bool> simulated,
    });

class $$MovementSampleRecordsTableFilterComposer
    extends Composer<_$DearTripDatabase, $MovementSampleRecordsTable> {
  $$MovementSampleRecordsTableFilterComposer({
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

  ColumnFilters<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get observedAtMillis => $composableBuilder(
    column: $table.observedAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get accuracyMeters => $composableBuilder(
    column: $table.accuracyMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get simulated => $composableBuilder(
    column: $table.simulated,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MovementSampleRecordsTableOrderingComposer
    extends Composer<_$DearTripDatabase, $MovementSampleRecordsTable> {
  $$MovementSampleRecordsTableOrderingComposer({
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

  ColumnOrderings<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get observedAtMillis => $composableBuilder(
    column: $table.observedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get accuracyMeters => $composableBuilder(
    column: $table.accuracyMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get simulated => $composableBuilder(
    column: $table.simulated,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MovementSampleRecordsTableAnnotationComposer
    extends Composer<_$DearTripDatabase, $MovementSampleRecordsTable> {
  $$MovementSampleRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => column);

  GeneratedColumn<int> get observedAtMillis => $composableBuilder(
    column: $table.observedAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<double> get accuracyMeters => $composableBuilder(
    column: $table.accuracyMeters,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get simulated =>
      $composableBuilder(column: $table.simulated, builder: (column) => column);
}

class $$MovementSampleRecordsTableTableManager
    extends
        RootTableManager<
          _$DearTripDatabase,
          $MovementSampleRecordsTable,
          MovementSampleRecord,
          $$MovementSampleRecordsTableFilterComposer,
          $$MovementSampleRecordsTableOrderingComposer,
          $$MovementSampleRecordsTableAnnotationComposer,
          $$MovementSampleRecordsTableCreateCompanionBuilder,
          $$MovementSampleRecordsTableUpdateCompanionBuilder,
          (
            MovementSampleRecord,
            BaseReferences<
              _$DearTripDatabase,
              $MovementSampleRecordsTable,
              MovementSampleRecord
            >,
          ),
          MovementSampleRecord,
          PrefetchHooks Function()
        > {
  $$MovementSampleRecordsTableTableManager(
    _$DearTripDatabase db,
    $MovementSampleRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$MovementSampleRecordsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$MovementSampleRecordsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$MovementSampleRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> tripId = const Value.absent(),
                Value<int> observedAtMillis = const Value.absent(),
                Value<double> latitude = const Value.absent(),
                Value<double> longitude = const Value.absent(),
                Value<double> accuracyMeters = const Value.absent(),
                Value<bool> simulated = const Value.absent(),
              }) => MovementSampleRecordsCompanion(
                id: id,
                tripId: tripId,
                observedAtMillis: observedAtMillis,
                latitude: latitude,
                longitude: longitude,
                accuracyMeters: accuracyMeters,
                simulated: simulated,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String tripId,
                required int observedAtMillis,
                required double latitude,
                required double longitude,
                required double accuracyMeters,
                required bool simulated,
              }) => MovementSampleRecordsCompanion.insert(
                id: id,
                tripId: tripId,
                observedAtMillis: observedAtMillis,
                latitude: latitude,
                longitude: longitude,
                accuracyMeters: accuracyMeters,
                simulated: simulated,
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

typedef $$MovementSampleRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$DearTripDatabase,
      $MovementSampleRecordsTable,
      MovementSampleRecord,
      $$MovementSampleRecordsTableFilterComposer,
      $$MovementSampleRecordsTableOrderingComposer,
      $$MovementSampleRecordsTableAnnotationComposer,
      $$MovementSampleRecordsTableCreateCompanionBuilder,
      $$MovementSampleRecordsTableUpdateCompanionBuilder,
      (
        MovementSampleRecord,
        BaseReferences<
          _$DearTripDatabase,
          $MovementSampleRecordsTable,
          MovementSampleRecord
        >,
      ),
      MovementSampleRecord,
      PrefetchHooks Function()
    >;
typedef $$MemoryDraftRecordsTableCreateCompanionBuilder =
    MemoryDraftRecordsCompanion Function({
      required String tripId,
      Value<String?> pendingToken,
      Value<String?> batchId,
      Value<String> selectionJson,
      Value<bool> includeMovement,
      Value<String> access,
      Value<int> examined,
      Value<int> available,
      Value<bool> partial,
      Value<DateTime?> preparedAtUtc,
      Value<int> rowid,
    });
typedef $$MemoryDraftRecordsTableUpdateCompanionBuilder =
    MemoryDraftRecordsCompanion Function({
      Value<String> tripId,
      Value<String?> pendingToken,
      Value<String?> batchId,
      Value<String> selectionJson,
      Value<bool> includeMovement,
      Value<String> access,
      Value<int> examined,
      Value<int> available,
      Value<bool> partial,
      Value<DateTime?> preparedAtUtc,
      Value<int> rowid,
    });

class $$MemoryDraftRecordsTableFilterComposer
    extends Composer<_$DearTripDatabase, $MemoryDraftRecordsTable> {
  $$MemoryDraftRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pendingToken => $composableBuilder(
    column: $table.pendingToken,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get batchId => $composableBuilder(
    column: $table.batchId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get selectionJson => $composableBuilder(
    column: $table.selectionJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get includeMovement => $composableBuilder(
    column: $table.includeMovement,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get access => $composableBuilder(
    column: $table.access,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get examined => $composableBuilder(
    column: $table.examined,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get available => $composableBuilder(
    column: $table.available,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get partial => $composableBuilder(
    column: $table.partial,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get preparedAtUtc => $composableBuilder(
    column: $table.preparedAtUtc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MemoryDraftRecordsTableOrderingComposer
    extends Composer<_$DearTripDatabase, $MemoryDraftRecordsTable> {
  $$MemoryDraftRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pendingToken => $composableBuilder(
    column: $table.pendingToken,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get batchId => $composableBuilder(
    column: $table.batchId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get selectionJson => $composableBuilder(
    column: $table.selectionJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get includeMovement => $composableBuilder(
    column: $table.includeMovement,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get access => $composableBuilder(
    column: $table.access,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get examined => $composableBuilder(
    column: $table.examined,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get available => $composableBuilder(
    column: $table.available,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get partial => $composableBuilder(
    column: $table.partial,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get preparedAtUtc => $composableBuilder(
    column: $table.preparedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MemoryDraftRecordsTableAnnotationComposer
    extends Composer<_$DearTripDatabase, $MemoryDraftRecordsTable> {
  $$MemoryDraftRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => column);

  GeneratedColumn<String> get pendingToken => $composableBuilder(
    column: $table.pendingToken,
    builder: (column) => column,
  );

  GeneratedColumn<String> get batchId =>
      $composableBuilder(column: $table.batchId, builder: (column) => column);

  GeneratedColumn<String> get selectionJson => $composableBuilder(
    column: $table.selectionJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get includeMovement => $composableBuilder(
    column: $table.includeMovement,
    builder: (column) => column,
  );

  GeneratedColumn<String> get access =>
      $composableBuilder(column: $table.access, builder: (column) => column);

  GeneratedColumn<int> get examined =>
      $composableBuilder(column: $table.examined, builder: (column) => column);

  GeneratedColumn<int> get available =>
      $composableBuilder(column: $table.available, builder: (column) => column);

  GeneratedColumn<bool> get partial =>
      $composableBuilder(column: $table.partial, builder: (column) => column);

  GeneratedColumn<DateTime> get preparedAtUtc => $composableBuilder(
    column: $table.preparedAtUtc,
    builder: (column) => column,
  );
}

class $$MemoryDraftRecordsTableTableManager
    extends
        RootTableManager<
          _$DearTripDatabase,
          $MemoryDraftRecordsTable,
          MemoryDraftRecord,
          $$MemoryDraftRecordsTableFilterComposer,
          $$MemoryDraftRecordsTableOrderingComposer,
          $$MemoryDraftRecordsTableAnnotationComposer,
          $$MemoryDraftRecordsTableCreateCompanionBuilder,
          $$MemoryDraftRecordsTableUpdateCompanionBuilder,
          (
            MemoryDraftRecord,
            BaseReferences<
              _$DearTripDatabase,
              $MemoryDraftRecordsTable,
              MemoryDraftRecord
            >,
          ),
          MemoryDraftRecord,
          PrefetchHooks Function()
        > {
  $$MemoryDraftRecordsTableTableManager(
    _$DearTripDatabase db,
    $MemoryDraftRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$MemoryDraftRecordsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$MemoryDraftRecordsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$MemoryDraftRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> tripId = const Value.absent(),
                Value<String?> pendingToken = const Value.absent(),
                Value<String?> batchId = const Value.absent(),
                Value<String> selectionJson = const Value.absent(),
                Value<bool> includeMovement = const Value.absent(),
                Value<String> access = const Value.absent(),
                Value<int> examined = const Value.absent(),
                Value<int> available = const Value.absent(),
                Value<bool> partial = const Value.absent(),
                Value<DateTime?> preparedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MemoryDraftRecordsCompanion(
                tripId: tripId,
                pendingToken: pendingToken,
                batchId: batchId,
                selectionJson: selectionJson,
                includeMovement: includeMovement,
                access: access,
                examined: examined,
                available: available,
                partial: partial,
                preparedAtUtc: preparedAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String tripId,
                Value<String?> pendingToken = const Value.absent(),
                Value<String?> batchId = const Value.absent(),
                Value<String> selectionJson = const Value.absent(),
                Value<bool> includeMovement = const Value.absent(),
                Value<String> access = const Value.absent(),
                Value<int> examined = const Value.absent(),
                Value<int> available = const Value.absent(),
                Value<bool> partial = const Value.absent(),
                Value<DateTime?> preparedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MemoryDraftRecordsCompanion.insert(
                tripId: tripId,
                pendingToken: pendingToken,
                batchId: batchId,
                selectionJson: selectionJson,
                includeMovement: includeMovement,
                access: access,
                examined: examined,
                available: available,
                partial: partial,
                preparedAtUtc: preparedAtUtc,
                rowid: rowid,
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

typedef $$MemoryDraftRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$DearTripDatabase,
      $MemoryDraftRecordsTable,
      MemoryDraftRecord,
      $$MemoryDraftRecordsTableFilterComposer,
      $$MemoryDraftRecordsTableOrderingComposer,
      $$MemoryDraftRecordsTableAnnotationComposer,
      $$MemoryDraftRecordsTableCreateCompanionBuilder,
      $$MemoryDraftRecordsTableUpdateCompanionBuilder,
      (
        MemoryDraftRecord,
        BaseReferences<
          _$DearTripDatabase,
          $MemoryDraftRecordsTable,
          MemoryDraftRecord
        >,
      ),
      MemoryDraftRecord,
      PrefetchHooks Function()
    >;
typedef $$MemoryCleanupRecordsTableCreateCompanionBuilder =
    MemoryCleanupRecordsCompanion Function({
      required String relativePath,
      Value<String> state,
      Value<int> rowid,
    });
typedef $$MemoryCleanupRecordsTableUpdateCompanionBuilder =
    MemoryCleanupRecordsCompanion Function({
      Value<String> relativePath,
      Value<String> state,
      Value<int> rowid,
    });

class $$MemoryCleanupRecordsTableFilterComposer
    extends Composer<_$DearTripDatabase, $MemoryCleanupRecordsTable> {
  $$MemoryCleanupRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get relativePath => $composableBuilder(
    column: $table.relativePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MemoryCleanupRecordsTableOrderingComposer
    extends Composer<_$DearTripDatabase, $MemoryCleanupRecordsTable> {
  $$MemoryCleanupRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get relativePath => $composableBuilder(
    column: $table.relativePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MemoryCleanupRecordsTableAnnotationComposer
    extends Composer<_$DearTripDatabase, $MemoryCleanupRecordsTable> {
  $$MemoryCleanupRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get relativePath => $composableBuilder(
    column: $table.relativePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);
}

class $$MemoryCleanupRecordsTableTableManager
    extends
        RootTableManager<
          _$DearTripDatabase,
          $MemoryCleanupRecordsTable,
          MemoryCleanupRecord,
          $$MemoryCleanupRecordsTableFilterComposer,
          $$MemoryCleanupRecordsTableOrderingComposer,
          $$MemoryCleanupRecordsTableAnnotationComposer,
          $$MemoryCleanupRecordsTableCreateCompanionBuilder,
          $$MemoryCleanupRecordsTableUpdateCompanionBuilder,
          (
            MemoryCleanupRecord,
            BaseReferences<
              _$DearTripDatabase,
              $MemoryCleanupRecordsTable,
              MemoryCleanupRecord
            >,
          ),
          MemoryCleanupRecord,
          PrefetchHooks Function()
        > {
  $$MemoryCleanupRecordsTableTableManager(
    _$DearTripDatabase db,
    $MemoryCleanupRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$MemoryCleanupRecordsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$MemoryCleanupRecordsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$MemoryCleanupRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> relativePath = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MemoryCleanupRecordsCompanion(
                relativePath: relativePath,
                state: state,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String relativePath,
                Value<String> state = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MemoryCleanupRecordsCompanion.insert(
                relativePath: relativePath,
                state: state,
                rowid: rowid,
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

typedef $$MemoryCleanupRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$DearTripDatabase,
      $MemoryCleanupRecordsTable,
      MemoryCleanupRecord,
      $$MemoryCleanupRecordsTableFilterComposer,
      $$MemoryCleanupRecordsTableOrderingComposer,
      $$MemoryCleanupRecordsTableAnnotationComposer,
      $$MemoryCleanupRecordsTableCreateCompanionBuilder,
      $$MemoryCleanupRecordsTableUpdateCompanionBuilder,
      (
        MemoryCleanupRecord,
        BaseReferences<
          _$DearTripDatabase,
          $MemoryCleanupRecordsTable,
          MemoryCleanupRecord
        >,
      ),
      MemoryCleanupRecord,
      PrefetchHooks Function()
    >;

class $DearTripDatabaseManager {
  final _$DearTripDatabase _db;
  $DearTripDatabaseManager(this._db);
  $$TripRecordsTableTableManager get tripRecords =>
      $$TripRecordsTableTableManager(_db, _db.tripRecords);
  $$OpeningNotificationRecordsTableTableManager
  get openingNotificationRecords =>
      $$OpeningNotificationRecordsTableTableManager(
        _db,
        _db.openingNotificationRecords,
      );
  $$NotificationSettingsRecordsTableTableManager
  get notificationSettingsRecords =>
      $$NotificationSettingsRecordsTableTableManager(
        _db,
        _db.notificationSettingsRecords,
      );
  $$MovementConsentRecordsTableTableManager get movementConsentRecords =>
      $$MovementConsentRecordsTableTableManager(
        _db,
        _db.movementConsentRecords,
      );
  $$MovementSampleRecordsTableTableManager get movementSampleRecords =>
      $$MovementSampleRecordsTableTableManager(_db, _db.movementSampleRecords);
  $$MemoryDraftRecordsTableTableManager get memoryDraftRecords =>
      $$MemoryDraftRecordsTableTableManager(_db, _db.memoryDraftRecords);
  $$MemoryCleanupRecordsTableTableManager get memoryCleanupRecords =>
      $$MemoryCleanupRecordsTableTableManager(_db, _db.memoryCleanupRecords);
}
