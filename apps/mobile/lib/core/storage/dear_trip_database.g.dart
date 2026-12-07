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
          ..write('updatedAtUtc: $updatedAtUtc')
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
          other.updatedAtUtc == this.updatedAtUtc);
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
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$DearTripDatabase extends GeneratedDatabase {
  _$DearTripDatabase(QueryExecutor e) : super(e);
  $DearTripDatabaseManager get managers => $DearTripDatabaseManager(this);
  late final $TripRecordsTable tripRecords = $TripRecordsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [tripRecords];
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

class $DearTripDatabaseManager {
  final _$DearTripDatabase _db;
  $DearTripDatabaseManager(this._db);
  $$TripRecordsTableTableManager get tripRecords =>
      $$TripRecordsTableTableManager(_db, _db.tripRecords);
}
