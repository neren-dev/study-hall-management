// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $StudentsTable extends Students with TableInfo<$StudentsTable, Student> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => uuid.v4(),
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
  static const VerificationMeta _ageMeta = const VerificationMeta('age');
  @override
  late final GeneratedColumn<int> age = GeneratedColumn<int>(
    'age',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneNumMeta = const VerificationMeta(
    'phoneNum',
  );
  @override
  late final GeneratedColumn<String> phoneNum = GeneratedColumn<String>(
    'phone_num',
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
    clientDefault: () => DateTime.now(),
  );
  static const VerificationMeta _lastUpdatedAtMeta = const VerificationMeta(
    'lastUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastUpdatedAt =
      GeneratedColumn<DateTime>(
        'last_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        clientDefault: () => DateTime.now(),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    age,
    phoneNum,
    createdAt,
    lastUpdatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'students';
  @override
  VerificationContext validateIntegrity(
    Insertable<Student> instance, {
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
    if (data.containsKey('age')) {
      context.handle(
        _ageMeta,
        age.isAcceptableOrUnknown(data['age']!, _ageMeta),
      );
    }
    if (data.containsKey('phone_num')) {
      context.handle(
        _phoneNumMeta,
        phoneNum.isAcceptableOrUnknown(data['phone_num']!, _phoneNumMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('last_updated_at')) {
      context.handle(
        _lastUpdatedAtMeta,
        lastUpdatedAt.isAcceptableOrUnknown(
          data['last_updated_at']!,
          _lastUpdatedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Student map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Student(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      age: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}age'],
      ),
      phoneNum: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone_num'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      lastUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_updated_at'],
      )!,
    );
  }

  @override
  $StudentsTable createAlias(String alias) {
    return $StudentsTable(attachedDatabase, alias);
  }
}

class Student extends DataClass implements Insertable<Student> {
  final String id;
  final String name;
  final int? age;
  final String? phoneNum;
  final DateTime createdAt;
  final DateTime lastUpdatedAt;
  const Student({
    required this.id,
    required this.name,
    this.age,
    this.phoneNum,
    required this.createdAt,
    required this.lastUpdatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || age != null) {
      map['age'] = Variable<int>(age);
    }
    if (!nullToAbsent || phoneNum != null) {
      map['phone_num'] = Variable<String>(phoneNum);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['last_updated_at'] = Variable<DateTime>(lastUpdatedAt);
    return map;
  }

  StudentsCompanion toCompanion(bool nullToAbsent) {
    return StudentsCompanion(
      id: Value(id),
      name: Value(name),
      age: age == null && nullToAbsent ? const Value.absent() : Value(age),
      phoneNum: phoneNum == null && nullToAbsent
          ? const Value.absent()
          : Value(phoneNum),
      createdAt: Value(createdAt),
      lastUpdatedAt: Value(lastUpdatedAt),
    );
  }

  factory Student.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Student(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      age: serializer.fromJson<int?>(json['age']),
      phoneNum: serializer.fromJson<String?>(json['phoneNum']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      lastUpdatedAt: serializer.fromJson<DateTime>(json['lastUpdatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'age': serializer.toJson<int?>(age),
      'phoneNum': serializer.toJson<String?>(phoneNum),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'lastUpdatedAt': serializer.toJson<DateTime>(lastUpdatedAt),
    };
  }

  Student copyWith({
    String? id,
    String? name,
    Value<int?> age = const Value.absent(),
    Value<String?> phoneNum = const Value.absent(),
    DateTime? createdAt,
    DateTime? lastUpdatedAt,
  }) => Student(
    id: id ?? this.id,
    name: name ?? this.name,
    age: age.present ? age.value : this.age,
    phoneNum: phoneNum.present ? phoneNum.value : this.phoneNum,
    createdAt: createdAt ?? this.createdAt,
    lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
  );
  Student copyWithCompanion(StudentsCompanion data) {
    return Student(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      age: data.age.present ? data.age.value : this.age,
      phoneNum: data.phoneNum.present ? data.phoneNum.value : this.phoneNum,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      lastUpdatedAt: data.lastUpdatedAt.present
          ? data.lastUpdatedAt.value
          : this.lastUpdatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Student(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('age: $age, ')
          ..write('phoneNum: $phoneNum, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastUpdatedAt: $lastUpdatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, age, phoneNum, createdAt, lastUpdatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Student &&
          other.id == this.id &&
          other.name == this.name &&
          other.age == this.age &&
          other.phoneNum == this.phoneNum &&
          other.createdAt == this.createdAt &&
          other.lastUpdatedAt == this.lastUpdatedAt);
}

class StudentsCompanion extends UpdateCompanion<Student> {
  final Value<String> id;
  final Value<String> name;
  final Value<int?> age;
  final Value<String?> phoneNum;
  final Value<DateTime> createdAt;
  final Value<DateTime> lastUpdatedAt;
  final Value<int> rowid;
  const StudentsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.age = const Value.absent(),
    this.phoneNum = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.lastUpdatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StudentsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.age = const Value.absent(),
    this.phoneNum = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.lastUpdatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : name = Value(name);
  static Insertable<Student> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? age,
    Expression<String>? phoneNum,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? lastUpdatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (age != null) 'age': age,
      if (phoneNum != null) 'phone_num': phoneNum,
      if (createdAt != null) 'created_at': createdAt,
      if (lastUpdatedAt != null) 'last_updated_at': lastUpdatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StudentsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int?>? age,
    Value<String?>? phoneNum,
    Value<DateTime>? createdAt,
    Value<DateTime>? lastUpdatedAt,
    Value<int>? rowid,
  }) {
    return StudentsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      phoneNum: phoneNum ?? this.phoneNum,
      createdAt: createdAt ?? this.createdAt,
      lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (age.present) {
      map['age'] = Variable<int>(age.value);
    }
    if (phoneNum.present) {
      map['phone_num'] = Variable<String>(phoneNum.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (lastUpdatedAt.present) {
      map['last_updated_at'] = Variable<DateTime>(lastUpdatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudentsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('age: $age, ')
          ..write('phoneNum: $phoneNum, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastUpdatedAt: $lastUpdatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StudentPlansTable extends StudentPlans
    with TableInfo<$StudentPlansTable, StudentPlan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudentPlansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => uuid.v4(),
  );
  static const VerificationMeta _planNameMeta = const VerificationMeta(
    'planName',
  );
  @override
  late final GeneratedColumn<String> planName = GeneratedColumn<String>(
    'plan_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<String> studentId = GeneratedColumn<String>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES students (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _dailyMinuteLeftMeta = const VerificationMeta(
    'dailyMinuteLeft',
  );
  @override
  late final GeneratedColumn<int> dailyMinuteLeft = GeneratedColumn<int>(
    'daily_minute_left',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _validityInDaysMeta = const VerificationMeta(
    'validityInDays',
  );
  @override
  late final GeneratedColumn<int> validityInDays = GeneratedColumn<int>(
    'validity_in_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expiresAtMeta = const VerificationMeta(
    'expiresAt',
  );
  @override
  late final GeneratedColumn<DateTime> expiresAt = GeneratedColumn<DateTime>(
    'expires_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dailyMinuteLimitMeta = const VerificationMeta(
    'dailyMinuteLimit',
  );
  @override
  late final GeneratedColumn<int> dailyMinuteLimit = GeneratedColumn<int>(
    'daily_minute_limit',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastDailyResetAtMeta = const VerificationMeta(
    'lastDailyResetAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastDailyResetAt =
      GeneratedColumn<DateTime>(
        'last_daily_reset_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<int> price = GeneratedColumn<int>(
    'price',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _purchasedAtMeta = const VerificationMeta(
    'purchasedAt',
  );
  @override
  late final GeneratedColumn<DateTime> purchasedAt = GeneratedColumn<DateTime>(
    'purchased_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now(),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    planName,
    studentId,
    dailyMinuteLeft,
    validityInDays,
    expiresAt,
    dailyMinuteLimit,
    lastDailyResetAt,
    price,
    purchasedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'student_plans';
  @override
  VerificationContext validateIntegrity(
    Insertable<StudentPlan> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('plan_name')) {
      context.handle(
        _planNameMeta,
        planName.isAcceptableOrUnknown(data['plan_name']!, _planNameMeta),
      );
    } else if (isInserting) {
      context.missing(_planNameMeta);
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('daily_minute_left')) {
      context.handle(
        _dailyMinuteLeftMeta,
        dailyMinuteLeft.isAcceptableOrUnknown(
          data['daily_minute_left']!,
          _dailyMinuteLeftMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dailyMinuteLeftMeta);
    }
    if (data.containsKey('validity_in_days')) {
      context.handle(
        _validityInDaysMeta,
        validityInDays.isAcceptableOrUnknown(
          data['validity_in_days']!,
          _validityInDaysMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_validityInDaysMeta);
    }
    if (data.containsKey('expires_at')) {
      context.handle(
        _expiresAtMeta,
        expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta),
      );
    } else if (isInserting) {
      context.missing(_expiresAtMeta);
    }
    if (data.containsKey('daily_minute_limit')) {
      context.handle(
        _dailyMinuteLimitMeta,
        dailyMinuteLimit.isAcceptableOrUnknown(
          data['daily_minute_limit']!,
          _dailyMinuteLimitMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dailyMinuteLimitMeta);
    }
    if (data.containsKey('last_daily_reset_at')) {
      context.handle(
        _lastDailyResetAtMeta,
        lastDailyResetAt.isAcceptableOrUnknown(
          data['last_daily_reset_at']!,
          _lastDailyResetAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastDailyResetAtMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('purchased_at')) {
      context.handle(
        _purchasedAtMeta,
        purchasedAt.isAcceptableOrUnknown(
          data['purchased_at']!,
          _purchasedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StudentPlan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudentPlan(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      planName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_name'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}student_id'],
      )!,
      dailyMinuteLeft: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_minute_left'],
      )!,
      validityInDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}validity_in_days'],
      )!,
      expiresAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expires_at'],
      )!,
      dailyMinuteLimit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_minute_limit'],
      )!,
      lastDailyResetAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_daily_reset_at'],
      )!,
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price'],
      )!,
      purchasedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}purchased_at'],
      )!,
    );
  }

  @override
  $StudentPlansTable createAlias(String alias) {
    return $StudentPlansTable(attachedDatabase, alias);
  }
}

class StudentPlan extends DataClass implements Insertable<StudentPlan> {
  final String id;
  final String planName;
  final String studentId;
  final int dailyMinuteLeft;
  final int validityInDays;
  final DateTime expiresAt;
  final int dailyMinuteLimit;
  final DateTime lastDailyResetAt;
  final int price;
  final DateTime purchasedAt;
  const StudentPlan({
    required this.id,
    required this.planName,
    required this.studentId,
    required this.dailyMinuteLeft,
    required this.validityInDays,
    required this.expiresAt,
    required this.dailyMinuteLimit,
    required this.lastDailyResetAt,
    required this.price,
    required this.purchasedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['plan_name'] = Variable<String>(planName);
    map['student_id'] = Variable<String>(studentId);
    map['daily_minute_left'] = Variable<int>(dailyMinuteLeft);
    map['validity_in_days'] = Variable<int>(validityInDays);
    map['expires_at'] = Variable<DateTime>(expiresAt);
    map['daily_minute_limit'] = Variable<int>(dailyMinuteLimit);
    map['last_daily_reset_at'] = Variable<DateTime>(lastDailyResetAt);
    map['price'] = Variable<int>(price);
    map['purchased_at'] = Variable<DateTime>(purchasedAt);
    return map;
  }

  StudentPlansCompanion toCompanion(bool nullToAbsent) {
    return StudentPlansCompanion(
      id: Value(id),
      planName: Value(planName),
      studentId: Value(studentId),
      dailyMinuteLeft: Value(dailyMinuteLeft),
      validityInDays: Value(validityInDays),
      expiresAt: Value(expiresAt),
      dailyMinuteLimit: Value(dailyMinuteLimit),
      lastDailyResetAt: Value(lastDailyResetAt),
      price: Value(price),
      purchasedAt: Value(purchasedAt),
    );
  }

  factory StudentPlan.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudentPlan(
      id: serializer.fromJson<String>(json['id']),
      planName: serializer.fromJson<String>(json['planName']),
      studentId: serializer.fromJson<String>(json['studentId']),
      dailyMinuteLeft: serializer.fromJson<int>(json['dailyMinuteLeft']),
      validityInDays: serializer.fromJson<int>(json['validityInDays']),
      expiresAt: serializer.fromJson<DateTime>(json['expiresAt']),
      dailyMinuteLimit: serializer.fromJson<int>(json['dailyMinuteLimit']),
      lastDailyResetAt: serializer.fromJson<DateTime>(json['lastDailyResetAt']),
      price: serializer.fromJson<int>(json['price']),
      purchasedAt: serializer.fromJson<DateTime>(json['purchasedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'planName': serializer.toJson<String>(planName),
      'studentId': serializer.toJson<String>(studentId),
      'dailyMinuteLeft': serializer.toJson<int>(dailyMinuteLeft),
      'validityInDays': serializer.toJson<int>(validityInDays),
      'expiresAt': serializer.toJson<DateTime>(expiresAt),
      'dailyMinuteLimit': serializer.toJson<int>(dailyMinuteLimit),
      'lastDailyResetAt': serializer.toJson<DateTime>(lastDailyResetAt),
      'price': serializer.toJson<int>(price),
      'purchasedAt': serializer.toJson<DateTime>(purchasedAt),
    };
  }

  StudentPlan copyWith({
    String? id,
    String? planName,
    String? studentId,
    int? dailyMinuteLeft,
    int? validityInDays,
    DateTime? expiresAt,
    int? dailyMinuteLimit,
    DateTime? lastDailyResetAt,
    int? price,
    DateTime? purchasedAt,
  }) => StudentPlan(
    id: id ?? this.id,
    planName: planName ?? this.planName,
    studentId: studentId ?? this.studentId,
    dailyMinuteLeft: dailyMinuteLeft ?? this.dailyMinuteLeft,
    validityInDays: validityInDays ?? this.validityInDays,
    expiresAt: expiresAt ?? this.expiresAt,
    dailyMinuteLimit: dailyMinuteLimit ?? this.dailyMinuteLimit,
    lastDailyResetAt: lastDailyResetAt ?? this.lastDailyResetAt,
    price: price ?? this.price,
    purchasedAt: purchasedAt ?? this.purchasedAt,
  );
  StudentPlan copyWithCompanion(StudentPlansCompanion data) {
    return StudentPlan(
      id: data.id.present ? data.id.value : this.id,
      planName: data.planName.present ? data.planName.value : this.planName,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      dailyMinuteLeft: data.dailyMinuteLeft.present
          ? data.dailyMinuteLeft.value
          : this.dailyMinuteLeft,
      validityInDays: data.validityInDays.present
          ? data.validityInDays.value
          : this.validityInDays,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
      dailyMinuteLimit: data.dailyMinuteLimit.present
          ? data.dailyMinuteLimit.value
          : this.dailyMinuteLimit,
      lastDailyResetAt: data.lastDailyResetAt.present
          ? data.lastDailyResetAt.value
          : this.lastDailyResetAt,
      price: data.price.present ? data.price.value : this.price,
      purchasedAt: data.purchasedAt.present
          ? data.purchasedAt.value
          : this.purchasedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudentPlan(')
          ..write('id: $id, ')
          ..write('planName: $planName, ')
          ..write('studentId: $studentId, ')
          ..write('dailyMinuteLeft: $dailyMinuteLeft, ')
          ..write('validityInDays: $validityInDays, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('dailyMinuteLimit: $dailyMinuteLimit, ')
          ..write('lastDailyResetAt: $lastDailyResetAt, ')
          ..write('price: $price, ')
          ..write('purchasedAt: $purchasedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    planName,
    studentId,
    dailyMinuteLeft,
    validityInDays,
    expiresAt,
    dailyMinuteLimit,
    lastDailyResetAt,
    price,
    purchasedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudentPlan &&
          other.id == this.id &&
          other.planName == this.planName &&
          other.studentId == this.studentId &&
          other.dailyMinuteLeft == this.dailyMinuteLeft &&
          other.validityInDays == this.validityInDays &&
          other.expiresAt == this.expiresAt &&
          other.dailyMinuteLimit == this.dailyMinuteLimit &&
          other.lastDailyResetAt == this.lastDailyResetAt &&
          other.price == this.price &&
          other.purchasedAt == this.purchasedAt);
}

class StudentPlansCompanion extends UpdateCompanion<StudentPlan> {
  final Value<String> id;
  final Value<String> planName;
  final Value<String> studentId;
  final Value<int> dailyMinuteLeft;
  final Value<int> validityInDays;
  final Value<DateTime> expiresAt;
  final Value<int> dailyMinuteLimit;
  final Value<DateTime> lastDailyResetAt;
  final Value<int> price;
  final Value<DateTime> purchasedAt;
  final Value<int> rowid;
  const StudentPlansCompanion({
    this.id = const Value.absent(),
    this.planName = const Value.absent(),
    this.studentId = const Value.absent(),
    this.dailyMinuteLeft = const Value.absent(),
    this.validityInDays = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.dailyMinuteLimit = const Value.absent(),
    this.lastDailyResetAt = const Value.absent(),
    this.price = const Value.absent(),
    this.purchasedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StudentPlansCompanion.insert({
    this.id = const Value.absent(),
    required String planName,
    required String studentId,
    required int dailyMinuteLeft,
    required int validityInDays,
    required DateTime expiresAt,
    required int dailyMinuteLimit,
    required DateTime lastDailyResetAt,
    required int price,
    this.purchasedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : planName = Value(planName),
       studentId = Value(studentId),
       dailyMinuteLeft = Value(dailyMinuteLeft),
       validityInDays = Value(validityInDays),
       expiresAt = Value(expiresAt),
       dailyMinuteLimit = Value(dailyMinuteLimit),
       lastDailyResetAt = Value(lastDailyResetAt),
       price = Value(price);
  static Insertable<StudentPlan> custom({
    Expression<String>? id,
    Expression<String>? planName,
    Expression<String>? studentId,
    Expression<int>? dailyMinuteLeft,
    Expression<int>? validityInDays,
    Expression<DateTime>? expiresAt,
    Expression<int>? dailyMinuteLimit,
    Expression<DateTime>? lastDailyResetAt,
    Expression<int>? price,
    Expression<DateTime>? purchasedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (planName != null) 'plan_name': planName,
      if (studentId != null) 'student_id': studentId,
      if (dailyMinuteLeft != null) 'daily_minute_left': dailyMinuteLeft,
      if (validityInDays != null) 'validity_in_days': validityInDays,
      if (expiresAt != null) 'expires_at': expiresAt,
      if (dailyMinuteLimit != null) 'daily_minute_limit': dailyMinuteLimit,
      if (lastDailyResetAt != null) 'last_daily_reset_at': lastDailyResetAt,
      if (price != null) 'price': price,
      if (purchasedAt != null) 'purchased_at': purchasedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StudentPlansCompanion copyWith({
    Value<String>? id,
    Value<String>? planName,
    Value<String>? studentId,
    Value<int>? dailyMinuteLeft,
    Value<int>? validityInDays,
    Value<DateTime>? expiresAt,
    Value<int>? dailyMinuteLimit,
    Value<DateTime>? lastDailyResetAt,
    Value<int>? price,
    Value<DateTime>? purchasedAt,
    Value<int>? rowid,
  }) {
    return StudentPlansCompanion(
      id: id ?? this.id,
      planName: planName ?? this.planName,
      studentId: studentId ?? this.studentId,
      dailyMinuteLeft: dailyMinuteLeft ?? this.dailyMinuteLeft,
      validityInDays: validityInDays ?? this.validityInDays,
      expiresAt: expiresAt ?? this.expiresAt,
      dailyMinuteLimit: dailyMinuteLimit ?? this.dailyMinuteLimit,
      lastDailyResetAt: lastDailyResetAt ?? this.lastDailyResetAt,
      price: price ?? this.price,
      purchasedAt: purchasedAt ?? this.purchasedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (planName.present) {
      map['plan_name'] = Variable<String>(planName.value);
    }
    if (studentId.present) {
      map['student_id'] = Variable<String>(studentId.value);
    }
    if (dailyMinuteLeft.present) {
      map['daily_minute_left'] = Variable<int>(dailyMinuteLeft.value);
    }
    if (validityInDays.present) {
      map['validity_in_days'] = Variable<int>(validityInDays.value);
    }
    if (expiresAt.present) {
      map['expires_at'] = Variable<DateTime>(expiresAt.value);
    }
    if (dailyMinuteLimit.present) {
      map['daily_minute_limit'] = Variable<int>(dailyMinuteLimit.value);
    }
    if (lastDailyResetAt.present) {
      map['last_daily_reset_at'] = Variable<DateTime>(lastDailyResetAt.value);
    }
    if (price.present) {
      map['price'] = Variable<int>(price.value);
    }
    if (purchasedAt.present) {
      map['purchased_at'] = Variable<DateTime>(purchasedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudentPlansCompanion(')
          ..write('id: $id, ')
          ..write('planName: $planName, ')
          ..write('studentId: $studentId, ')
          ..write('dailyMinuteLeft: $dailyMinuteLeft, ')
          ..write('validityInDays: $validityInDays, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('dailyMinuteLimit: $dailyMinuteLimit, ')
          ..write('lastDailyResetAt: $lastDailyResetAt, ')
          ..write('price: $price, ')
          ..write('purchasedAt: $purchasedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FloorsTable extends Floors with TableInfo<$FloorsTable, Floor> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FloorsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => uuid.v4(),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _sortIndexMeta = const VerificationMeta(
    'sortIndex',
  );
  @override
  late final GeneratedColumn<int> sortIndex = GeneratedColumn<int>(
    'sort_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastUpdatedAtMeta = const VerificationMeta(
    'lastUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastUpdatedAt =
      GeneratedColumn<DateTime>(
        'last_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [id, name, sortIndex, lastUpdatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'floors';
  @override
  VerificationContext validateIntegrity(
    Insertable<Floor> instance, {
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
    if (data.containsKey('sort_index')) {
      context.handle(
        _sortIndexMeta,
        sortIndex.isAcceptableOrUnknown(data['sort_index']!, _sortIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_sortIndexMeta);
    }
    if (data.containsKey('last_updated_at')) {
      context.handle(
        _lastUpdatedAtMeta,
        lastUpdatedAt.isAcceptableOrUnknown(
          data['last_updated_at']!,
          _lastUpdatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastUpdatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Floor map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Floor(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      sortIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_index'],
      )!,
      lastUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_updated_at'],
      )!,
    );
  }

  @override
  $FloorsTable createAlias(String alias) {
    return $FloorsTable(attachedDatabase, alias);
  }
}

class Floor extends DataClass implements Insertable<Floor> {
  final String id;
  final String name;
  final int sortIndex;
  final DateTime lastUpdatedAt;
  const Floor({
    required this.id,
    required this.name,
    required this.sortIndex,
    required this.lastUpdatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['sort_index'] = Variable<int>(sortIndex);
    map['last_updated_at'] = Variable<DateTime>(lastUpdatedAt);
    return map;
  }

  FloorsCompanion toCompanion(bool nullToAbsent) {
    return FloorsCompanion(
      id: Value(id),
      name: Value(name),
      sortIndex: Value(sortIndex),
      lastUpdatedAt: Value(lastUpdatedAt),
    );
  }

  factory Floor.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Floor(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      sortIndex: serializer.fromJson<int>(json['sortIndex']),
      lastUpdatedAt: serializer.fromJson<DateTime>(json['lastUpdatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'sortIndex': serializer.toJson<int>(sortIndex),
      'lastUpdatedAt': serializer.toJson<DateTime>(lastUpdatedAt),
    };
  }

  Floor copyWith({
    String? id,
    String? name,
    int? sortIndex,
    DateTime? lastUpdatedAt,
  }) => Floor(
    id: id ?? this.id,
    name: name ?? this.name,
    sortIndex: sortIndex ?? this.sortIndex,
    lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
  );
  Floor copyWithCompanion(FloorsCompanion data) {
    return Floor(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      sortIndex: data.sortIndex.present ? data.sortIndex.value : this.sortIndex,
      lastUpdatedAt: data.lastUpdatedAt.present
          ? data.lastUpdatedAt.value
          : this.lastUpdatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Floor(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sortIndex: $sortIndex, ')
          ..write('lastUpdatedAt: $lastUpdatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, sortIndex, lastUpdatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Floor &&
          other.id == this.id &&
          other.name == this.name &&
          other.sortIndex == this.sortIndex &&
          other.lastUpdatedAt == this.lastUpdatedAt);
}

class FloorsCompanion extends UpdateCompanion<Floor> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> sortIndex;
  final Value<DateTime> lastUpdatedAt;
  final Value<int> rowid;
  const FloorsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.sortIndex = const Value.absent(),
    this.lastUpdatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FloorsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int sortIndex,
    required DateTime lastUpdatedAt,
    this.rowid = const Value.absent(),
  }) : name = Value(name),
       sortIndex = Value(sortIndex),
       lastUpdatedAt = Value(lastUpdatedAt);
  static Insertable<Floor> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? sortIndex,
    Expression<DateTime>? lastUpdatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (sortIndex != null) 'sort_index': sortIndex,
      if (lastUpdatedAt != null) 'last_updated_at': lastUpdatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FloorsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int>? sortIndex,
    Value<DateTime>? lastUpdatedAt,
    Value<int>? rowid,
  }) {
    return FloorsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      sortIndex: sortIndex ?? this.sortIndex,
      lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sortIndex.present) {
      map['sort_index'] = Variable<int>(sortIndex.value);
    }
    if (lastUpdatedAt.present) {
      map['last_updated_at'] = Variable<DateTime>(lastUpdatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FloorsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sortIndex: $sortIndex, ')
          ..write('lastUpdatedAt: $lastUpdatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SectionsTable extends Sections with TableInfo<$SectionsTable, Section> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => uuid.v4(),
  );
  static const VerificationMeta _floorIdMeta = const VerificationMeta(
    'floorId',
  );
  @override
  late final GeneratedColumn<String> floorId = GeneratedColumn<String>(
    'floor_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES floors (id) ON UPDATE CASCADE ON DELETE CASCADE',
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
  static const VerificationMeta _sortIndexMeta = const VerificationMeta(
    'sortIndex',
  );
  @override
  late final GeneratedColumn<int> sortIndex = GeneratedColumn<int>(
    'sort_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastUpdatedAtMeta = const VerificationMeta(
    'lastUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastUpdatedAt =
      GeneratedColumn<DateTime>(
        'last_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    floorId,
    name,
    sortIndex,
    lastUpdatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sections';
  @override
  VerificationContext validateIntegrity(
    Insertable<Section> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('floor_id')) {
      context.handle(
        _floorIdMeta,
        floorId.isAcceptableOrUnknown(data['floor_id']!, _floorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_floorIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sort_index')) {
      context.handle(
        _sortIndexMeta,
        sortIndex.isAcceptableOrUnknown(data['sort_index']!, _sortIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_sortIndexMeta);
    }
    if (data.containsKey('last_updated_at')) {
      context.handle(
        _lastUpdatedAtMeta,
        lastUpdatedAt.isAcceptableOrUnknown(
          data['last_updated_at']!,
          _lastUpdatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastUpdatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Section map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Section(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      floorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}floor_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      sortIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_index'],
      )!,
      lastUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_updated_at'],
      )!,
    );
  }

  @override
  $SectionsTable createAlias(String alias) {
    return $SectionsTable(attachedDatabase, alias);
  }
}

class Section extends DataClass implements Insertable<Section> {
  final String id;
  final String floorId;
  final String name;
  final int sortIndex;
  final DateTime lastUpdatedAt;
  const Section({
    required this.id,
    required this.floorId,
    required this.name,
    required this.sortIndex,
    required this.lastUpdatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['floor_id'] = Variable<String>(floorId);
    map['name'] = Variable<String>(name);
    map['sort_index'] = Variable<int>(sortIndex);
    map['last_updated_at'] = Variable<DateTime>(lastUpdatedAt);
    return map;
  }

  SectionsCompanion toCompanion(bool nullToAbsent) {
    return SectionsCompanion(
      id: Value(id),
      floorId: Value(floorId),
      name: Value(name),
      sortIndex: Value(sortIndex),
      lastUpdatedAt: Value(lastUpdatedAt),
    );
  }

  factory Section.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Section(
      id: serializer.fromJson<String>(json['id']),
      floorId: serializer.fromJson<String>(json['floorId']),
      name: serializer.fromJson<String>(json['name']),
      sortIndex: serializer.fromJson<int>(json['sortIndex']),
      lastUpdatedAt: serializer.fromJson<DateTime>(json['lastUpdatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'floorId': serializer.toJson<String>(floorId),
      'name': serializer.toJson<String>(name),
      'sortIndex': serializer.toJson<int>(sortIndex),
      'lastUpdatedAt': serializer.toJson<DateTime>(lastUpdatedAt),
    };
  }

  Section copyWith({
    String? id,
    String? floorId,
    String? name,
    int? sortIndex,
    DateTime? lastUpdatedAt,
  }) => Section(
    id: id ?? this.id,
    floorId: floorId ?? this.floorId,
    name: name ?? this.name,
    sortIndex: sortIndex ?? this.sortIndex,
    lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
  );
  Section copyWithCompanion(SectionsCompanion data) {
    return Section(
      id: data.id.present ? data.id.value : this.id,
      floorId: data.floorId.present ? data.floorId.value : this.floorId,
      name: data.name.present ? data.name.value : this.name,
      sortIndex: data.sortIndex.present ? data.sortIndex.value : this.sortIndex,
      lastUpdatedAt: data.lastUpdatedAt.present
          ? data.lastUpdatedAt.value
          : this.lastUpdatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Section(')
          ..write('id: $id, ')
          ..write('floorId: $floorId, ')
          ..write('name: $name, ')
          ..write('sortIndex: $sortIndex, ')
          ..write('lastUpdatedAt: $lastUpdatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, floorId, name, sortIndex, lastUpdatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Section &&
          other.id == this.id &&
          other.floorId == this.floorId &&
          other.name == this.name &&
          other.sortIndex == this.sortIndex &&
          other.lastUpdatedAt == this.lastUpdatedAt);
}

class SectionsCompanion extends UpdateCompanion<Section> {
  final Value<String> id;
  final Value<String> floorId;
  final Value<String> name;
  final Value<int> sortIndex;
  final Value<DateTime> lastUpdatedAt;
  final Value<int> rowid;
  const SectionsCompanion({
    this.id = const Value.absent(),
    this.floorId = const Value.absent(),
    this.name = const Value.absent(),
    this.sortIndex = const Value.absent(),
    this.lastUpdatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SectionsCompanion.insert({
    this.id = const Value.absent(),
    required String floorId,
    required String name,
    required int sortIndex,
    required DateTime lastUpdatedAt,
    this.rowid = const Value.absent(),
  }) : floorId = Value(floorId),
       name = Value(name),
       sortIndex = Value(sortIndex),
       lastUpdatedAt = Value(lastUpdatedAt);
  static Insertable<Section> custom({
    Expression<String>? id,
    Expression<String>? floorId,
    Expression<String>? name,
    Expression<int>? sortIndex,
    Expression<DateTime>? lastUpdatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (floorId != null) 'floor_id': floorId,
      if (name != null) 'name': name,
      if (sortIndex != null) 'sort_index': sortIndex,
      if (lastUpdatedAt != null) 'last_updated_at': lastUpdatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SectionsCompanion copyWith({
    Value<String>? id,
    Value<String>? floorId,
    Value<String>? name,
    Value<int>? sortIndex,
    Value<DateTime>? lastUpdatedAt,
    Value<int>? rowid,
  }) {
    return SectionsCompanion(
      id: id ?? this.id,
      floorId: floorId ?? this.floorId,
      name: name ?? this.name,
      sortIndex: sortIndex ?? this.sortIndex,
      lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (floorId.present) {
      map['floor_id'] = Variable<String>(floorId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sortIndex.present) {
      map['sort_index'] = Variable<int>(sortIndex.value);
    }
    if (lastUpdatedAt.present) {
      map['last_updated_at'] = Variable<DateTime>(lastUpdatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SectionsCompanion(')
          ..write('id: $id, ')
          ..write('floorId: $floorId, ')
          ..write('name: $name, ')
          ..write('sortIndex: $sortIndex, ')
          ..write('lastUpdatedAt: $lastUpdatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SeatsTable extends Seats with TableInfo<$SeatsTable, Seat> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SeatsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => uuid.v4(),
  );
  static const VerificationMeta _sectionIdMeta = const VerificationMeta(
    'sectionId',
  );
  @override
  late final GeneratedColumn<String> sectionId = GeneratedColumn<String>(
    'section_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sections (id) ON UPDATE CASCADE ON DELETE CASCADE',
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
  static const VerificationMeta _sortIndexMeta = const VerificationMeta(
    'sortIndex',
  );
  @override
  late final GeneratedColumn<int> sortIndex = GeneratedColumn<int>(
    'sort_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastUpdatedAtMeta = const VerificationMeta(
    'lastUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastUpdatedAt =
      GeneratedColumn<DateTime>(
        'last_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sectionId,
    name,
    sortIndex,
    lastUpdatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'seats';
  @override
  VerificationContext validateIntegrity(
    Insertable<Seat> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('section_id')) {
      context.handle(
        _sectionIdMeta,
        sectionId.isAcceptableOrUnknown(data['section_id']!, _sectionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sectionIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sort_index')) {
      context.handle(
        _sortIndexMeta,
        sortIndex.isAcceptableOrUnknown(data['sort_index']!, _sortIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_sortIndexMeta);
    }
    if (data.containsKey('last_updated_at')) {
      context.handle(
        _lastUpdatedAtMeta,
        lastUpdatedAt.isAcceptableOrUnknown(
          data['last_updated_at']!,
          _lastUpdatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastUpdatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Seat map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Seat(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}section_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      sortIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_index'],
      )!,
      lastUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_updated_at'],
      )!,
    );
  }

  @override
  $SeatsTable createAlias(String alias) {
    return $SeatsTable(attachedDatabase, alias);
  }
}

class Seat extends DataClass implements Insertable<Seat> {
  final String id;
  final String sectionId;
  final String name;
  final int sortIndex;
  final DateTime lastUpdatedAt;
  const Seat({
    required this.id,
    required this.sectionId,
    required this.name,
    required this.sortIndex,
    required this.lastUpdatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['section_id'] = Variable<String>(sectionId);
    map['name'] = Variable<String>(name);
    map['sort_index'] = Variable<int>(sortIndex);
    map['last_updated_at'] = Variable<DateTime>(lastUpdatedAt);
    return map;
  }

  SeatsCompanion toCompanion(bool nullToAbsent) {
    return SeatsCompanion(
      id: Value(id),
      sectionId: Value(sectionId),
      name: Value(name),
      sortIndex: Value(sortIndex),
      lastUpdatedAt: Value(lastUpdatedAt),
    );
  }

  factory Seat.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Seat(
      id: serializer.fromJson<String>(json['id']),
      sectionId: serializer.fromJson<String>(json['sectionId']),
      name: serializer.fromJson<String>(json['name']),
      sortIndex: serializer.fromJson<int>(json['sortIndex']),
      lastUpdatedAt: serializer.fromJson<DateTime>(json['lastUpdatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sectionId': serializer.toJson<String>(sectionId),
      'name': serializer.toJson<String>(name),
      'sortIndex': serializer.toJson<int>(sortIndex),
      'lastUpdatedAt': serializer.toJson<DateTime>(lastUpdatedAt),
    };
  }

  Seat copyWith({
    String? id,
    String? sectionId,
    String? name,
    int? sortIndex,
    DateTime? lastUpdatedAt,
  }) => Seat(
    id: id ?? this.id,
    sectionId: sectionId ?? this.sectionId,
    name: name ?? this.name,
    sortIndex: sortIndex ?? this.sortIndex,
    lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
  );
  Seat copyWithCompanion(SeatsCompanion data) {
    return Seat(
      id: data.id.present ? data.id.value : this.id,
      sectionId: data.sectionId.present ? data.sectionId.value : this.sectionId,
      name: data.name.present ? data.name.value : this.name,
      sortIndex: data.sortIndex.present ? data.sortIndex.value : this.sortIndex,
      lastUpdatedAt: data.lastUpdatedAt.present
          ? data.lastUpdatedAt.value
          : this.lastUpdatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Seat(')
          ..write('id: $id, ')
          ..write('sectionId: $sectionId, ')
          ..write('name: $name, ')
          ..write('sortIndex: $sortIndex, ')
          ..write('lastUpdatedAt: $lastUpdatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, sectionId, name, sortIndex, lastUpdatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Seat &&
          other.id == this.id &&
          other.sectionId == this.sectionId &&
          other.name == this.name &&
          other.sortIndex == this.sortIndex &&
          other.lastUpdatedAt == this.lastUpdatedAt);
}

class SeatsCompanion extends UpdateCompanion<Seat> {
  final Value<String> id;
  final Value<String> sectionId;
  final Value<String> name;
  final Value<int> sortIndex;
  final Value<DateTime> lastUpdatedAt;
  final Value<int> rowid;
  const SeatsCompanion({
    this.id = const Value.absent(),
    this.sectionId = const Value.absent(),
    this.name = const Value.absent(),
    this.sortIndex = const Value.absent(),
    this.lastUpdatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SeatsCompanion.insert({
    this.id = const Value.absent(),
    required String sectionId,
    required String name,
    required int sortIndex,
    required DateTime lastUpdatedAt,
    this.rowid = const Value.absent(),
  }) : sectionId = Value(sectionId),
       name = Value(name),
       sortIndex = Value(sortIndex),
       lastUpdatedAt = Value(lastUpdatedAt);
  static Insertable<Seat> custom({
    Expression<String>? id,
    Expression<String>? sectionId,
    Expression<String>? name,
    Expression<int>? sortIndex,
    Expression<DateTime>? lastUpdatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sectionId != null) 'section_id': sectionId,
      if (name != null) 'name': name,
      if (sortIndex != null) 'sort_index': sortIndex,
      if (lastUpdatedAt != null) 'last_updated_at': lastUpdatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SeatsCompanion copyWith({
    Value<String>? id,
    Value<String>? sectionId,
    Value<String>? name,
    Value<int>? sortIndex,
    Value<DateTime>? lastUpdatedAt,
    Value<int>? rowid,
  }) {
    return SeatsCompanion(
      id: id ?? this.id,
      sectionId: sectionId ?? this.sectionId,
      name: name ?? this.name,
      sortIndex: sortIndex ?? this.sortIndex,
      lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sectionId.present) {
      map['section_id'] = Variable<String>(sectionId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sortIndex.present) {
      map['sort_index'] = Variable<int>(sortIndex.value);
    }
    if (lastUpdatedAt.present) {
      map['last_updated_at'] = Variable<DateTime>(lastUpdatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SeatsCompanion(')
          ..write('id: $id, ')
          ..write('sectionId: $sectionId, ')
          ..write('name: $name, ')
          ..write('sortIndex: $sortIndex, ')
          ..write('lastUpdatedAt: $lastUpdatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ActiveStudentsTable extends ActiveStudents
    with TableInfo<$ActiveStudentsTable, ActiveStudent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActiveStudentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES students (id) ON UPDATE CASCADE ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _activePlanIdMeta = const VerificationMeta(
    'activePlanId',
  );
  @override
  late final GeneratedColumn<String> activePlanId = GeneratedColumn<String>(
    'active_plan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES student_plans (id) ON UPDATE CASCADE ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _enteredAtMeta = const VerificationMeta(
    'enteredAt',
  );
  @override
  late final GeneratedColumn<DateTime> enteredAt = GeneratedColumn<DateTime>(
    'entered_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now(),
  );
  static const VerificationMeta _currentPlanStartedAtMeta =
      const VerificationMeta('currentPlanStartedAt');
  @override
  late final GeneratedColumn<DateTime> currentPlanStartedAt =
      GeneratedColumn<DateTime>(
        'current_plan_started_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        clientDefault: () => DateTime.now(),
      );
  static const VerificationMeta _seatIdMeta = const VerificationMeta('seatId');
  @override
  late final GeneratedColumn<String> seatId = GeneratedColumn<String>(
    'seat_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES seats (id) ON UPDATE CASCADE ON DELETE RESTRICT',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    activePlanId,
    enteredAt,
    currentPlanStartedAt,
    seatId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'active_students';
  @override
  VerificationContext validateIntegrity(
    Insertable<ActiveStudent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('active_plan_id')) {
      context.handle(
        _activePlanIdMeta,
        activePlanId.isAcceptableOrUnknown(
          data['active_plan_id']!,
          _activePlanIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_activePlanIdMeta);
    }
    if (data.containsKey('entered_at')) {
      context.handle(
        _enteredAtMeta,
        enteredAt.isAcceptableOrUnknown(data['entered_at']!, _enteredAtMeta),
      );
    }
    if (data.containsKey('current_plan_started_at')) {
      context.handle(
        _currentPlanStartedAtMeta,
        currentPlanStartedAt.isAcceptableOrUnknown(
          data['current_plan_started_at']!,
          _currentPlanStartedAtMeta,
        ),
      );
    }
    if (data.containsKey('seat_id')) {
      context.handle(
        _seatIdMeta,
        seatId.isAcceptableOrUnknown(data['seat_id']!, _seatIdMeta),
      );
    } else if (isInserting) {
      context.missing(_seatIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ActiveStudent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActiveStudent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      activePlanId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}active_plan_id'],
      )!,
      enteredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}entered_at'],
      )!,
      currentPlanStartedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}current_plan_started_at'],
      )!,
      seatId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}seat_id'],
      )!,
    );
  }

  @override
  $ActiveStudentsTable createAlias(String alias) {
    return $ActiveStudentsTable(attachedDatabase, alias);
  }
}

class ActiveStudent extends DataClass implements Insertable<ActiveStudent> {
  final String id;
  final String activePlanId;
  final DateTime enteredAt;
  final DateTime currentPlanStartedAt;
  final String seatId;
  const ActiveStudent({
    required this.id,
    required this.activePlanId,
    required this.enteredAt,
    required this.currentPlanStartedAt,
    required this.seatId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['active_plan_id'] = Variable<String>(activePlanId);
    map['entered_at'] = Variable<DateTime>(enteredAt);
    map['current_plan_started_at'] = Variable<DateTime>(currentPlanStartedAt);
    map['seat_id'] = Variable<String>(seatId);
    return map;
  }

  ActiveStudentsCompanion toCompanion(bool nullToAbsent) {
    return ActiveStudentsCompanion(
      id: Value(id),
      activePlanId: Value(activePlanId),
      enteredAt: Value(enteredAt),
      currentPlanStartedAt: Value(currentPlanStartedAt),
      seatId: Value(seatId),
    );
  }

  factory ActiveStudent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActiveStudent(
      id: serializer.fromJson<String>(json['id']),
      activePlanId: serializer.fromJson<String>(json['activePlanId']),
      enteredAt: serializer.fromJson<DateTime>(json['enteredAt']),
      currentPlanStartedAt: serializer.fromJson<DateTime>(
        json['currentPlanStartedAt'],
      ),
      seatId: serializer.fromJson<String>(json['seatId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'activePlanId': serializer.toJson<String>(activePlanId),
      'enteredAt': serializer.toJson<DateTime>(enteredAt),
      'currentPlanStartedAt': serializer.toJson<DateTime>(currentPlanStartedAt),
      'seatId': serializer.toJson<String>(seatId),
    };
  }

  ActiveStudent copyWith({
    String? id,
    String? activePlanId,
    DateTime? enteredAt,
    DateTime? currentPlanStartedAt,
    String? seatId,
  }) => ActiveStudent(
    id: id ?? this.id,
    activePlanId: activePlanId ?? this.activePlanId,
    enteredAt: enteredAt ?? this.enteredAt,
    currentPlanStartedAt: currentPlanStartedAt ?? this.currentPlanStartedAt,
    seatId: seatId ?? this.seatId,
  );
  ActiveStudent copyWithCompanion(ActiveStudentsCompanion data) {
    return ActiveStudent(
      id: data.id.present ? data.id.value : this.id,
      activePlanId: data.activePlanId.present
          ? data.activePlanId.value
          : this.activePlanId,
      enteredAt: data.enteredAt.present ? data.enteredAt.value : this.enteredAt,
      currentPlanStartedAt: data.currentPlanStartedAt.present
          ? data.currentPlanStartedAt.value
          : this.currentPlanStartedAt,
      seatId: data.seatId.present ? data.seatId.value : this.seatId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActiveStudent(')
          ..write('id: $id, ')
          ..write('activePlanId: $activePlanId, ')
          ..write('enteredAt: $enteredAt, ')
          ..write('currentPlanStartedAt: $currentPlanStartedAt, ')
          ..write('seatId: $seatId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, activePlanId, enteredAt, currentPlanStartedAt, seatId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActiveStudent &&
          other.id == this.id &&
          other.activePlanId == this.activePlanId &&
          other.enteredAt == this.enteredAt &&
          other.currentPlanStartedAt == this.currentPlanStartedAt &&
          other.seatId == this.seatId);
}

class ActiveStudentsCompanion extends UpdateCompanion<ActiveStudent> {
  final Value<String> id;
  final Value<String> activePlanId;
  final Value<DateTime> enteredAt;
  final Value<DateTime> currentPlanStartedAt;
  final Value<String> seatId;
  final Value<int> rowid;
  const ActiveStudentsCompanion({
    this.id = const Value.absent(),
    this.activePlanId = const Value.absent(),
    this.enteredAt = const Value.absent(),
    this.currentPlanStartedAt = const Value.absent(),
    this.seatId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ActiveStudentsCompanion.insert({
    required String id,
    required String activePlanId,
    this.enteredAt = const Value.absent(),
    this.currentPlanStartedAt = const Value.absent(),
    required String seatId,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       activePlanId = Value(activePlanId),
       seatId = Value(seatId);
  static Insertable<ActiveStudent> custom({
    Expression<String>? id,
    Expression<String>? activePlanId,
    Expression<DateTime>? enteredAt,
    Expression<DateTime>? currentPlanStartedAt,
    Expression<String>? seatId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (activePlanId != null) 'active_plan_id': activePlanId,
      if (enteredAt != null) 'entered_at': enteredAt,
      if (currentPlanStartedAt != null)
        'current_plan_started_at': currentPlanStartedAt,
      if (seatId != null) 'seat_id': seatId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ActiveStudentsCompanion copyWith({
    Value<String>? id,
    Value<String>? activePlanId,
    Value<DateTime>? enteredAt,
    Value<DateTime>? currentPlanStartedAt,
    Value<String>? seatId,
    Value<int>? rowid,
  }) {
    return ActiveStudentsCompanion(
      id: id ?? this.id,
      activePlanId: activePlanId ?? this.activePlanId,
      enteredAt: enteredAt ?? this.enteredAt,
      currentPlanStartedAt: currentPlanStartedAt ?? this.currentPlanStartedAt,
      seatId: seatId ?? this.seatId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (activePlanId.present) {
      map['active_plan_id'] = Variable<String>(activePlanId.value);
    }
    if (enteredAt.present) {
      map['entered_at'] = Variable<DateTime>(enteredAt.value);
    }
    if (currentPlanStartedAt.present) {
      map['current_plan_started_at'] = Variable<DateTime>(
        currentPlanStartedAt.value,
      );
    }
    if (seatId.present) {
      map['seat_id'] = Variable<String>(seatId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActiveStudentsCompanion(')
          ..write('id: $id, ')
          ..write('activePlanId: $activePlanId, ')
          ..write('enteredAt: $enteredAt, ')
          ..write('currentPlanStartedAt: $currentPlanStartedAt, ')
          ..write('seatId: $seatId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VisitLogsTable extends VisitLogs
    with TableInfo<$VisitLogsTable, VisitLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VisitLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<String> studentId = GeneratedColumn<String>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _studentNameMeta = const VerificationMeta(
    'studentName',
  );
  @override
  late final GeneratedColumn<String> studentName = GeneratedColumn<String>(
    'student_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timeMeta = const VerificationMeta('time');
  @override
  late final GeneratedColumn<DateTime> time = GeneratedColumn<DateTime>(
    'time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now(),
  );
  @override
  late final GeneratedColumnWithTypeConverter<StudentActionType, String>
  actionType = GeneratedColumn<String>(
    'action_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<StudentActionType>($VisitLogsTable.$converteractionType);
  @override
  List<GeneratedColumn> get $columns => [
    studentId,
    studentName,
    time,
    actionType,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'visit_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<VisitLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('student_name')) {
      context.handle(
        _studentNameMeta,
        studentName.isAcceptableOrUnknown(
          data['student_name']!,
          _studentNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_studentNameMeta);
    }
    if (data.containsKey('time')) {
      context.handle(
        _timeMeta,
        time.isAcceptableOrUnknown(data['time']!, _timeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  VisitLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VisitLog(
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}student_id'],
      )!,
      studentName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}student_name'],
      )!,
      time: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}time'],
      )!,
      actionType: $VisitLogsTable.$converteractionType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}action_type'],
        )!,
      ),
    );
  }

  @override
  $VisitLogsTable createAlias(String alias) {
    return $VisitLogsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<StudentActionType, String, String>
  $converteractionType = const EnumNameConverter<StudentActionType>(
    StudentActionType.values,
  );
}

class VisitLog extends DataClass implements Insertable<VisitLog> {
  final String studentId;
  final String studentName;
  final DateTime time;
  final StudentActionType actionType;
  const VisitLog({
    required this.studentId,
    required this.studentName,
    required this.time,
    required this.actionType,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['student_id'] = Variable<String>(studentId);
    map['student_name'] = Variable<String>(studentName);
    map['time'] = Variable<DateTime>(time);
    {
      map['action_type'] = Variable<String>(
        $VisitLogsTable.$converteractionType.toSql(actionType),
      );
    }
    return map;
  }

  VisitLogsCompanion toCompanion(bool nullToAbsent) {
    return VisitLogsCompanion(
      studentId: Value(studentId),
      studentName: Value(studentName),
      time: Value(time),
      actionType: Value(actionType),
    );
  }

  factory VisitLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VisitLog(
      studentId: serializer.fromJson<String>(json['studentId']),
      studentName: serializer.fromJson<String>(json['studentName']),
      time: serializer.fromJson<DateTime>(json['time']),
      actionType: $VisitLogsTable.$converteractionType.fromJson(
        serializer.fromJson<String>(json['actionType']),
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'studentId': serializer.toJson<String>(studentId),
      'studentName': serializer.toJson<String>(studentName),
      'time': serializer.toJson<DateTime>(time),
      'actionType': serializer.toJson<String>(
        $VisitLogsTable.$converteractionType.toJson(actionType),
      ),
    };
  }

  VisitLog copyWith({
    String? studentId,
    String? studentName,
    DateTime? time,
    StudentActionType? actionType,
  }) => VisitLog(
    studentId: studentId ?? this.studentId,
    studentName: studentName ?? this.studentName,
    time: time ?? this.time,
    actionType: actionType ?? this.actionType,
  );
  VisitLog copyWithCompanion(VisitLogsCompanion data) {
    return VisitLog(
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      studentName: data.studentName.present
          ? data.studentName.value
          : this.studentName,
      time: data.time.present ? data.time.value : this.time,
      actionType: data.actionType.present
          ? data.actionType.value
          : this.actionType,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VisitLog(')
          ..write('studentId: $studentId, ')
          ..write('studentName: $studentName, ')
          ..write('time: $time, ')
          ..write('actionType: $actionType')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(studentId, studentName, time, actionType);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VisitLog &&
          other.studentId == this.studentId &&
          other.studentName == this.studentName &&
          other.time == this.time &&
          other.actionType == this.actionType);
}

class VisitLogsCompanion extends UpdateCompanion<VisitLog> {
  final Value<String> studentId;
  final Value<String> studentName;
  final Value<DateTime> time;
  final Value<StudentActionType> actionType;
  final Value<int> rowid;
  const VisitLogsCompanion({
    this.studentId = const Value.absent(),
    this.studentName = const Value.absent(),
    this.time = const Value.absent(),
    this.actionType = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VisitLogsCompanion.insert({
    required String studentId,
    required String studentName,
    this.time = const Value.absent(),
    required StudentActionType actionType,
    this.rowid = const Value.absent(),
  }) : studentId = Value(studentId),
       studentName = Value(studentName),
       actionType = Value(actionType);
  static Insertable<VisitLog> custom({
    Expression<String>? studentId,
    Expression<String>? studentName,
    Expression<DateTime>? time,
    Expression<String>? actionType,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (studentId != null) 'student_id': studentId,
      if (studentName != null) 'student_name': studentName,
      if (time != null) 'time': time,
      if (actionType != null) 'action_type': actionType,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VisitLogsCompanion copyWith({
    Value<String>? studentId,
    Value<String>? studentName,
    Value<DateTime>? time,
    Value<StudentActionType>? actionType,
    Value<int>? rowid,
  }) {
    return VisitLogsCompanion(
      studentId: studentId ?? this.studentId,
      studentName: studentName ?? this.studentName,
      time: time ?? this.time,
      actionType: actionType ?? this.actionType,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (studentId.present) {
      map['student_id'] = Variable<String>(studentId.value);
    }
    if (studentName.present) {
      map['student_name'] = Variable<String>(studentName.value);
    }
    if (time.present) {
      map['time'] = Variable<DateTime>(time.value);
    }
    if (actionType.present) {
      map['action_type'] = Variable<String>(
        $VisitLogsTable.$converteractionType.toSql(actionType.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VisitLogsCompanion(')
          ..write('studentId: $studentId, ')
          ..write('studentName: $studentName, ')
          ..write('time: $time, ')
          ..write('actionType: $actionType, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlanPurchasesTable extends PlanPurchases
    with TableInfo<$PlanPurchasesTable, PlanPurchase> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlanPurchasesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<String> studentId = GeneratedColumn<String>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _snapshotStudentNameMeta =
      const VerificationMeta('snapshotStudentName');
  @override
  late final GeneratedColumn<String> snapshotStudentName =
      GeneratedColumn<String>(
        'snapshot_student_name',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _snapshotPlanNameMeta = const VerificationMeta(
    'snapshotPlanName',
  );
  @override
  late final GeneratedColumn<String> snapshotPlanName = GeneratedColumn<String>(
    'snapshot_plan_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _purchasedAtMeta = const VerificationMeta(
    'purchasedAt',
  );
  @override
  late final GeneratedColumn<DateTime> purchasedAt = GeneratedColumn<DateTime>(
    'purchased_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now(),
  );
  static const VerificationMeta _validityInDaysMeta = const VerificationMeta(
    'validityInDays',
  );
  @override
  late final GeneratedColumn<int> validityInDays = GeneratedColumn<int>(
    'validity_in_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dailyMinuteLimitMeta = const VerificationMeta(
    'dailyMinuteLimit',
  );
  @override
  late final GeneratedColumn<int> dailyMinuteLimit = GeneratedColumn<int>(
    'daily_minute_limit',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<int> price = GeneratedColumn<int>(
    'price',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isReactivatedMeta = const VerificationMeta(
    'isReactivated',
  );
  @override
  late final GeneratedColumn<bool> isReactivated = GeneratedColumn<bool>(
    'is_reactivated',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_reactivated" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    studentId,
    snapshotStudentName,
    snapshotPlanName,
    purchasedAt,
    validityInDays,
    dailyMinuteLimit,
    price,
    isReactivated,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plan_purchases';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlanPurchase> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('snapshot_student_name')) {
      context.handle(
        _snapshotStudentNameMeta,
        snapshotStudentName.isAcceptableOrUnknown(
          data['snapshot_student_name']!,
          _snapshotStudentNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_snapshotStudentNameMeta);
    }
    if (data.containsKey('snapshot_plan_name')) {
      context.handle(
        _snapshotPlanNameMeta,
        snapshotPlanName.isAcceptableOrUnknown(
          data['snapshot_plan_name']!,
          _snapshotPlanNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_snapshotPlanNameMeta);
    }
    if (data.containsKey('purchased_at')) {
      context.handle(
        _purchasedAtMeta,
        purchasedAt.isAcceptableOrUnknown(
          data['purchased_at']!,
          _purchasedAtMeta,
        ),
      );
    }
    if (data.containsKey('validity_in_days')) {
      context.handle(
        _validityInDaysMeta,
        validityInDays.isAcceptableOrUnknown(
          data['validity_in_days']!,
          _validityInDaysMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_validityInDaysMeta);
    }
    if (data.containsKey('daily_minute_limit')) {
      context.handle(
        _dailyMinuteLimitMeta,
        dailyMinuteLimit.isAcceptableOrUnknown(
          data['daily_minute_limit']!,
          _dailyMinuteLimitMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dailyMinuteLimitMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('is_reactivated')) {
      context.handle(
        _isReactivatedMeta,
        isReactivated.isAcceptableOrUnknown(
          data['is_reactivated']!,
          _isReactivatedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isReactivatedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  PlanPurchase map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlanPurchase(
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}student_id'],
      )!,
      snapshotStudentName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}snapshot_student_name'],
      )!,
      snapshotPlanName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}snapshot_plan_name'],
      )!,
      purchasedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}purchased_at'],
      )!,
      validityInDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}validity_in_days'],
      )!,
      dailyMinuteLimit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_minute_limit'],
      )!,
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price'],
      )!,
      isReactivated: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_reactivated'],
      )!,
    );
  }

  @override
  $PlanPurchasesTable createAlias(String alias) {
    return $PlanPurchasesTable(attachedDatabase, alias);
  }
}

class PlanPurchase extends DataClass implements Insertable<PlanPurchase> {
  final String studentId;
  final String snapshotStudentName;
  final String snapshotPlanName;
  final DateTime purchasedAt;
  final int validityInDays;
  final int dailyMinuteLimit;
  final int price;
  final bool isReactivated;
  const PlanPurchase({
    required this.studentId,
    required this.snapshotStudentName,
    required this.snapshotPlanName,
    required this.purchasedAt,
    required this.validityInDays,
    required this.dailyMinuteLimit,
    required this.price,
    required this.isReactivated,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['student_id'] = Variable<String>(studentId);
    map['snapshot_student_name'] = Variable<String>(snapshotStudentName);
    map['snapshot_plan_name'] = Variable<String>(snapshotPlanName);
    map['purchased_at'] = Variable<DateTime>(purchasedAt);
    map['validity_in_days'] = Variable<int>(validityInDays);
    map['daily_minute_limit'] = Variable<int>(dailyMinuteLimit);
    map['price'] = Variable<int>(price);
    map['is_reactivated'] = Variable<bool>(isReactivated);
    return map;
  }

  PlanPurchasesCompanion toCompanion(bool nullToAbsent) {
    return PlanPurchasesCompanion(
      studentId: Value(studentId),
      snapshotStudentName: Value(snapshotStudentName),
      snapshotPlanName: Value(snapshotPlanName),
      purchasedAt: Value(purchasedAt),
      validityInDays: Value(validityInDays),
      dailyMinuteLimit: Value(dailyMinuteLimit),
      price: Value(price),
      isReactivated: Value(isReactivated),
    );
  }

  factory PlanPurchase.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlanPurchase(
      studentId: serializer.fromJson<String>(json['studentId']),
      snapshotStudentName: serializer.fromJson<String>(
        json['snapshotStudentName'],
      ),
      snapshotPlanName: serializer.fromJson<String>(json['snapshotPlanName']),
      purchasedAt: serializer.fromJson<DateTime>(json['purchasedAt']),
      validityInDays: serializer.fromJson<int>(json['validityInDays']),
      dailyMinuteLimit: serializer.fromJson<int>(json['dailyMinuteLimit']),
      price: serializer.fromJson<int>(json['price']),
      isReactivated: serializer.fromJson<bool>(json['isReactivated']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'studentId': serializer.toJson<String>(studentId),
      'snapshotStudentName': serializer.toJson<String>(snapshotStudentName),
      'snapshotPlanName': serializer.toJson<String>(snapshotPlanName),
      'purchasedAt': serializer.toJson<DateTime>(purchasedAt),
      'validityInDays': serializer.toJson<int>(validityInDays),
      'dailyMinuteLimit': serializer.toJson<int>(dailyMinuteLimit),
      'price': serializer.toJson<int>(price),
      'isReactivated': serializer.toJson<bool>(isReactivated),
    };
  }

  PlanPurchase copyWith({
    String? studentId,
    String? snapshotStudentName,
    String? snapshotPlanName,
    DateTime? purchasedAt,
    int? validityInDays,
    int? dailyMinuteLimit,
    int? price,
    bool? isReactivated,
  }) => PlanPurchase(
    studentId: studentId ?? this.studentId,
    snapshotStudentName: snapshotStudentName ?? this.snapshotStudentName,
    snapshotPlanName: snapshotPlanName ?? this.snapshotPlanName,
    purchasedAt: purchasedAt ?? this.purchasedAt,
    validityInDays: validityInDays ?? this.validityInDays,
    dailyMinuteLimit: dailyMinuteLimit ?? this.dailyMinuteLimit,
    price: price ?? this.price,
    isReactivated: isReactivated ?? this.isReactivated,
  );
  PlanPurchase copyWithCompanion(PlanPurchasesCompanion data) {
    return PlanPurchase(
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      snapshotStudentName: data.snapshotStudentName.present
          ? data.snapshotStudentName.value
          : this.snapshotStudentName,
      snapshotPlanName: data.snapshotPlanName.present
          ? data.snapshotPlanName.value
          : this.snapshotPlanName,
      purchasedAt: data.purchasedAt.present
          ? data.purchasedAt.value
          : this.purchasedAt,
      validityInDays: data.validityInDays.present
          ? data.validityInDays.value
          : this.validityInDays,
      dailyMinuteLimit: data.dailyMinuteLimit.present
          ? data.dailyMinuteLimit.value
          : this.dailyMinuteLimit,
      price: data.price.present ? data.price.value : this.price,
      isReactivated: data.isReactivated.present
          ? data.isReactivated.value
          : this.isReactivated,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlanPurchase(')
          ..write('studentId: $studentId, ')
          ..write('snapshotStudentName: $snapshotStudentName, ')
          ..write('snapshotPlanName: $snapshotPlanName, ')
          ..write('purchasedAt: $purchasedAt, ')
          ..write('validityInDays: $validityInDays, ')
          ..write('dailyMinuteLimit: $dailyMinuteLimit, ')
          ..write('price: $price, ')
          ..write('isReactivated: $isReactivated')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    studentId,
    snapshotStudentName,
    snapshotPlanName,
    purchasedAt,
    validityInDays,
    dailyMinuteLimit,
    price,
    isReactivated,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlanPurchase &&
          other.studentId == this.studentId &&
          other.snapshotStudentName == this.snapshotStudentName &&
          other.snapshotPlanName == this.snapshotPlanName &&
          other.purchasedAt == this.purchasedAt &&
          other.validityInDays == this.validityInDays &&
          other.dailyMinuteLimit == this.dailyMinuteLimit &&
          other.price == this.price &&
          other.isReactivated == this.isReactivated);
}

class PlanPurchasesCompanion extends UpdateCompanion<PlanPurchase> {
  final Value<String> studentId;
  final Value<String> snapshotStudentName;
  final Value<String> snapshotPlanName;
  final Value<DateTime> purchasedAt;
  final Value<int> validityInDays;
  final Value<int> dailyMinuteLimit;
  final Value<int> price;
  final Value<bool> isReactivated;
  final Value<int> rowid;
  const PlanPurchasesCompanion({
    this.studentId = const Value.absent(),
    this.snapshotStudentName = const Value.absent(),
    this.snapshotPlanName = const Value.absent(),
    this.purchasedAt = const Value.absent(),
    this.validityInDays = const Value.absent(),
    this.dailyMinuteLimit = const Value.absent(),
    this.price = const Value.absent(),
    this.isReactivated = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlanPurchasesCompanion.insert({
    required String studentId,
    required String snapshotStudentName,
    required String snapshotPlanName,
    this.purchasedAt = const Value.absent(),
    required int validityInDays,
    required int dailyMinuteLimit,
    required int price,
    required bool isReactivated,
    this.rowid = const Value.absent(),
  }) : studentId = Value(studentId),
       snapshotStudentName = Value(snapshotStudentName),
       snapshotPlanName = Value(snapshotPlanName),
       validityInDays = Value(validityInDays),
       dailyMinuteLimit = Value(dailyMinuteLimit),
       price = Value(price),
       isReactivated = Value(isReactivated);
  static Insertable<PlanPurchase> custom({
    Expression<String>? studentId,
    Expression<String>? snapshotStudentName,
    Expression<String>? snapshotPlanName,
    Expression<DateTime>? purchasedAt,
    Expression<int>? validityInDays,
    Expression<int>? dailyMinuteLimit,
    Expression<int>? price,
    Expression<bool>? isReactivated,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (studentId != null) 'student_id': studentId,
      if (snapshotStudentName != null)
        'snapshot_student_name': snapshotStudentName,
      if (snapshotPlanName != null) 'snapshot_plan_name': snapshotPlanName,
      if (purchasedAt != null) 'purchased_at': purchasedAt,
      if (validityInDays != null) 'validity_in_days': validityInDays,
      if (dailyMinuteLimit != null) 'daily_minute_limit': dailyMinuteLimit,
      if (price != null) 'price': price,
      if (isReactivated != null) 'is_reactivated': isReactivated,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlanPurchasesCompanion copyWith({
    Value<String>? studentId,
    Value<String>? snapshotStudentName,
    Value<String>? snapshotPlanName,
    Value<DateTime>? purchasedAt,
    Value<int>? validityInDays,
    Value<int>? dailyMinuteLimit,
    Value<int>? price,
    Value<bool>? isReactivated,
    Value<int>? rowid,
  }) {
    return PlanPurchasesCompanion(
      studentId: studentId ?? this.studentId,
      snapshotStudentName: snapshotStudentName ?? this.snapshotStudentName,
      snapshotPlanName: snapshotPlanName ?? this.snapshotPlanName,
      purchasedAt: purchasedAt ?? this.purchasedAt,
      validityInDays: validityInDays ?? this.validityInDays,
      dailyMinuteLimit: dailyMinuteLimit ?? this.dailyMinuteLimit,
      price: price ?? this.price,
      isReactivated: isReactivated ?? this.isReactivated,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (studentId.present) {
      map['student_id'] = Variable<String>(studentId.value);
    }
    if (snapshotStudentName.present) {
      map['snapshot_student_name'] = Variable<String>(
        snapshotStudentName.value,
      );
    }
    if (snapshotPlanName.present) {
      map['snapshot_plan_name'] = Variable<String>(snapshotPlanName.value);
    }
    if (purchasedAt.present) {
      map['purchased_at'] = Variable<DateTime>(purchasedAt.value);
    }
    if (validityInDays.present) {
      map['validity_in_days'] = Variable<int>(validityInDays.value);
    }
    if (dailyMinuteLimit.present) {
      map['daily_minute_limit'] = Variable<int>(dailyMinuteLimit.value);
    }
    if (price.present) {
      map['price'] = Variable<int>(price.value);
    }
    if (isReactivated.present) {
      map['is_reactivated'] = Variable<bool>(isReactivated.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlanPurchasesCompanion(')
          ..write('studentId: $studentId, ')
          ..write('snapshotStudentName: $snapshotStudentName, ')
          ..write('snapshotPlanName: $snapshotPlanName, ')
          ..write('purchasedAt: $purchasedAt, ')
          ..write('validityInDays: $validityInDays, ')
          ..write('dailyMinuteLimit: $dailyMinuteLimit, ')
          ..write('price: $price, ')
          ..write('isReactivated: $isReactivated, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlansTable extends Plans with TableInfo<$PlansTable, Plan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => uuid.v4(),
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
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<int> price = GeneratedColumn<int>(
    'price',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _validityInDaysMeta = const VerificationMeta(
    'validityInDays',
  );
  @override
  late final GeneratedColumn<int> validityInDays = GeneratedColumn<int>(
    'validity_in_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dailyMinuteLimitMeta = const VerificationMeta(
    'dailyMinuteLimit',
  );
  @override
  late final GeneratedColumn<int> dailyMinuteLimit = GeneratedColumn<int>(
    'daily_minute_limit',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    price,
    validityInDays,
    dailyMinuteLimit,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plans';
  @override
  VerificationContext validateIntegrity(
    Insertable<Plan> instance, {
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
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('validity_in_days')) {
      context.handle(
        _validityInDaysMeta,
        validityInDays.isAcceptableOrUnknown(
          data['validity_in_days']!,
          _validityInDaysMeta,
        ),
      );
    }
    if (data.containsKey('daily_minute_limit')) {
      context.handle(
        _dailyMinuteLimitMeta,
        dailyMinuteLimit.isAcceptableOrUnknown(
          data['daily_minute_limit']!,
          _dailyMinuteLimitMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Plan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Plan(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price'],
      )!,
      validityInDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}validity_in_days'],
      ),
      dailyMinuteLimit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_minute_limit'],
      ),
    );
  }

  @override
  $PlansTable createAlias(String alias) {
    return $PlansTable(attachedDatabase, alias);
  }
}

class Plan extends DataClass implements Insertable<Plan> {
  final String id;
  final String name;
  final int price;
  final int? validityInDays;
  final int? dailyMinuteLimit;
  const Plan({
    required this.id,
    required this.name,
    required this.price,
    this.validityInDays,
    this.dailyMinuteLimit,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['price'] = Variable<int>(price);
    if (!nullToAbsent || validityInDays != null) {
      map['validity_in_days'] = Variable<int>(validityInDays);
    }
    if (!nullToAbsent || dailyMinuteLimit != null) {
      map['daily_minute_limit'] = Variable<int>(dailyMinuteLimit);
    }
    return map;
  }

  PlansCompanion toCompanion(bool nullToAbsent) {
    return PlansCompanion(
      id: Value(id),
      name: Value(name),
      price: Value(price),
      validityInDays: validityInDays == null && nullToAbsent
          ? const Value.absent()
          : Value(validityInDays),
      dailyMinuteLimit: dailyMinuteLimit == null && nullToAbsent
          ? const Value.absent()
          : Value(dailyMinuteLimit),
    );
  }

  factory Plan.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Plan(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      price: serializer.fromJson<int>(json['price']),
      validityInDays: serializer.fromJson<int?>(json['validityInDays']),
      dailyMinuteLimit: serializer.fromJson<int?>(json['dailyMinuteLimit']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'price': serializer.toJson<int>(price),
      'validityInDays': serializer.toJson<int?>(validityInDays),
      'dailyMinuteLimit': serializer.toJson<int?>(dailyMinuteLimit),
    };
  }

  Plan copyWith({
    String? id,
    String? name,
    int? price,
    Value<int?> validityInDays = const Value.absent(),
    Value<int?> dailyMinuteLimit = const Value.absent(),
  }) => Plan(
    id: id ?? this.id,
    name: name ?? this.name,
    price: price ?? this.price,
    validityInDays: validityInDays.present
        ? validityInDays.value
        : this.validityInDays,
    dailyMinuteLimit: dailyMinuteLimit.present
        ? dailyMinuteLimit.value
        : this.dailyMinuteLimit,
  );
  Plan copyWithCompanion(PlansCompanion data) {
    return Plan(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      price: data.price.present ? data.price.value : this.price,
      validityInDays: data.validityInDays.present
          ? data.validityInDays.value
          : this.validityInDays,
      dailyMinuteLimit: data.dailyMinuteLimit.present
          ? data.dailyMinuteLimit.value
          : this.dailyMinuteLimit,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Plan(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('price: $price, ')
          ..write('validityInDays: $validityInDays, ')
          ..write('dailyMinuteLimit: $dailyMinuteLimit')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, price, validityInDays, dailyMinuteLimit);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Plan &&
          other.id == this.id &&
          other.name == this.name &&
          other.price == this.price &&
          other.validityInDays == this.validityInDays &&
          other.dailyMinuteLimit == this.dailyMinuteLimit);
}

class PlansCompanion extends UpdateCompanion<Plan> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> price;
  final Value<int?> validityInDays;
  final Value<int?> dailyMinuteLimit;
  final Value<int> rowid;
  const PlansCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.price = const Value.absent(),
    this.validityInDays = const Value.absent(),
    this.dailyMinuteLimit = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlansCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int price,
    this.validityInDays = const Value.absent(),
    this.dailyMinuteLimit = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : name = Value(name),
       price = Value(price);
  static Insertable<Plan> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? price,
    Expression<int>? validityInDays,
    Expression<int>? dailyMinuteLimit,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (price != null) 'price': price,
      if (validityInDays != null) 'validity_in_days': validityInDays,
      if (dailyMinuteLimit != null) 'daily_minute_limit': dailyMinuteLimit,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlansCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int>? price,
    Value<int?>? validityInDays,
    Value<int?>? dailyMinuteLimit,
    Value<int>? rowid,
  }) {
    return PlansCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      validityInDays: validityInDays ?? this.validityInDays,
      dailyMinuteLimit: dailyMinuteLimit ?? this.dailyMinuteLimit,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (price.present) {
      map['price'] = Variable<int>(price.value);
    }
    if (validityInDays.present) {
      map['validity_in_days'] = Variable<int>(validityInDays.value);
    }
    if (dailyMinuteLimit.present) {
      map['daily_minute_limit'] = Variable<int>(dailyMinuteLimit.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlansCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('price: $price, ')
          ..write('validityInDays: $validityInDays, ')
          ..write('dailyMinuteLimit: $dailyMinuteLimit, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlanSectionsTable extends PlanSections
    with TableInfo<$PlanSectionsTable, PlanSection> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlanSectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _planIdMeta = const VerificationMeta('planId');
  @override
  late final GeneratedColumn<String> planId = GeneratedColumn<String>(
    'plan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES plans (id) ON UPDATE CASCADE ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _sectionIdMeta = const VerificationMeta(
    'sectionId',
  );
  @override
  late final GeneratedColumn<String> sectionId = GeneratedColumn<String>(
    'section_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sections (id) ON UPDATE CASCADE ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [planId, sectionId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plan_sections';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlanSection> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('plan_id')) {
      context.handle(
        _planIdMeta,
        planId.isAcceptableOrUnknown(data['plan_id']!, _planIdMeta),
      );
    } else if (isInserting) {
      context.missing(_planIdMeta);
    }
    if (data.containsKey('section_id')) {
      context.handle(
        _sectionIdMeta,
        sectionId.isAcceptableOrUnknown(data['section_id']!, _sectionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sectionIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {planId, sectionId};
  @override
  PlanSection map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlanSection(
      planId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_id'],
      )!,
      sectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}section_id'],
      )!,
    );
  }

  @override
  $PlanSectionsTable createAlias(String alias) {
    return $PlanSectionsTable(attachedDatabase, alias);
  }
}

class PlanSection extends DataClass implements Insertable<PlanSection> {
  final String planId;
  final String sectionId;
  const PlanSection({required this.planId, required this.sectionId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['plan_id'] = Variable<String>(planId);
    map['section_id'] = Variable<String>(sectionId);
    return map;
  }

  PlanSectionsCompanion toCompanion(bool nullToAbsent) {
    return PlanSectionsCompanion(
      planId: Value(planId),
      sectionId: Value(sectionId),
    );
  }

  factory PlanSection.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlanSection(
      planId: serializer.fromJson<String>(json['planId']),
      sectionId: serializer.fromJson<String>(json['sectionId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'planId': serializer.toJson<String>(planId),
      'sectionId': serializer.toJson<String>(sectionId),
    };
  }

  PlanSection copyWith({String? planId, String? sectionId}) => PlanSection(
    planId: planId ?? this.planId,
    sectionId: sectionId ?? this.sectionId,
  );
  PlanSection copyWithCompanion(PlanSectionsCompanion data) {
    return PlanSection(
      planId: data.planId.present ? data.planId.value : this.planId,
      sectionId: data.sectionId.present ? data.sectionId.value : this.sectionId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlanSection(')
          ..write('planId: $planId, ')
          ..write('sectionId: $sectionId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(planId, sectionId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlanSection &&
          other.planId == this.planId &&
          other.sectionId == this.sectionId);
}

class PlanSectionsCompanion extends UpdateCompanion<PlanSection> {
  final Value<String> planId;
  final Value<String> sectionId;
  final Value<int> rowid;
  const PlanSectionsCompanion({
    this.planId = const Value.absent(),
    this.sectionId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlanSectionsCompanion.insert({
    required String planId,
    required String sectionId,
    this.rowid = const Value.absent(),
  }) : planId = Value(planId),
       sectionId = Value(sectionId);
  static Insertable<PlanSection> custom({
    Expression<String>? planId,
    Expression<String>? sectionId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (planId != null) 'plan_id': planId,
      if (sectionId != null) 'section_id': sectionId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlanSectionsCompanion copyWith({
    Value<String>? planId,
    Value<String>? sectionId,
    Value<int>? rowid,
  }) {
    return PlanSectionsCompanion(
      planId: planId ?? this.planId,
      sectionId: sectionId ?? this.sectionId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (planId.present) {
      map['plan_id'] = Variable<String>(planId.value);
    }
    if (sectionId.present) {
      map['section_id'] = Variable<String>(sectionId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlanSectionsCompanion(')
          ..write('planId: $planId, ')
          ..write('sectionId: $sectionId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StudentPlanSectionsTable extends StudentPlanSections
    with TableInfo<$StudentPlanSectionsTable, StudentPlanSection> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudentPlanSectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _studentPlanIdMeta = const VerificationMeta(
    'studentPlanId',
  );
  @override
  late final GeneratedColumn<String> studentPlanId = GeneratedColumn<String>(
    'student_plan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES student_plans (id) ON UPDATE CASCADE ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _sectionIdMeta = const VerificationMeta(
    'sectionId',
  );
  @override
  late final GeneratedColumn<String> sectionId = GeneratedColumn<String>(
    'section_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sections (id) ON DELETE RESTRICT',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [studentPlanId, sectionId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'student_plan_sections';
  @override
  VerificationContext validateIntegrity(
    Insertable<StudentPlanSection> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('student_plan_id')) {
      context.handle(
        _studentPlanIdMeta,
        studentPlanId.isAcceptableOrUnknown(
          data['student_plan_id']!,
          _studentPlanIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_studentPlanIdMeta);
    }
    if (data.containsKey('section_id')) {
      context.handle(
        _sectionIdMeta,
        sectionId.isAcceptableOrUnknown(data['section_id']!, _sectionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sectionIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {studentPlanId, sectionId};
  @override
  StudentPlanSection map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudentPlanSection(
      studentPlanId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}student_plan_id'],
      )!,
      sectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}section_id'],
      )!,
    );
  }

  @override
  $StudentPlanSectionsTable createAlias(String alias) {
    return $StudentPlanSectionsTable(attachedDatabase, alias);
  }
}

class StudentPlanSection extends DataClass
    implements Insertable<StudentPlanSection> {
  final String studentPlanId;
  final String sectionId;
  const StudentPlanSection({
    required this.studentPlanId,
    required this.sectionId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['student_plan_id'] = Variable<String>(studentPlanId);
    map['section_id'] = Variable<String>(sectionId);
    return map;
  }

  StudentPlanSectionsCompanion toCompanion(bool nullToAbsent) {
    return StudentPlanSectionsCompanion(
      studentPlanId: Value(studentPlanId),
      sectionId: Value(sectionId),
    );
  }

  factory StudentPlanSection.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudentPlanSection(
      studentPlanId: serializer.fromJson<String>(json['studentPlanId']),
      sectionId: serializer.fromJson<String>(json['sectionId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'studentPlanId': serializer.toJson<String>(studentPlanId),
      'sectionId': serializer.toJson<String>(sectionId),
    };
  }

  StudentPlanSection copyWith({String? studentPlanId, String? sectionId}) =>
      StudentPlanSection(
        studentPlanId: studentPlanId ?? this.studentPlanId,
        sectionId: sectionId ?? this.sectionId,
      );
  StudentPlanSection copyWithCompanion(StudentPlanSectionsCompanion data) {
    return StudentPlanSection(
      studentPlanId: data.studentPlanId.present
          ? data.studentPlanId.value
          : this.studentPlanId,
      sectionId: data.sectionId.present ? data.sectionId.value : this.sectionId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudentPlanSection(')
          ..write('studentPlanId: $studentPlanId, ')
          ..write('sectionId: $sectionId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(studentPlanId, sectionId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudentPlanSection &&
          other.studentPlanId == this.studentPlanId &&
          other.sectionId == this.sectionId);
}

class StudentPlanSectionsCompanion extends UpdateCompanion<StudentPlanSection> {
  final Value<String> studentPlanId;
  final Value<String> sectionId;
  final Value<int> rowid;
  const StudentPlanSectionsCompanion({
    this.studentPlanId = const Value.absent(),
    this.sectionId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StudentPlanSectionsCompanion.insert({
    required String studentPlanId,
    required String sectionId,
    this.rowid = const Value.absent(),
  }) : studentPlanId = Value(studentPlanId),
       sectionId = Value(sectionId);
  static Insertable<StudentPlanSection> custom({
    Expression<String>? studentPlanId,
    Expression<String>? sectionId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (studentPlanId != null) 'student_plan_id': studentPlanId,
      if (sectionId != null) 'section_id': sectionId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StudentPlanSectionsCompanion copyWith({
    Value<String>? studentPlanId,
    Value<String>? sectionId,
    Value<int>? rowid,
  }) {
    return StudentPlanSectionsCompanion(
      studentPlanId: studentPlanId ?? this.studentPlanId,
      sectionId: sectionId ?? this.sectionId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (studentPlanId.present) {
      map['student_plan_id'] = Variable<String>(studentPlanId.value);
    }
    if (sectionId.present) {
      map['section_id'] = Variable<String>(sectionId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudentPlanSectionsCompanion(')
          ..write('studentPlanId: $studentPlanId, ')
          ..write('sectionId: $sectionId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $StudentsTable students = $StudentsTable(this);
  late final $StudentPlansTable studentPlans = $StudentPlansTable(this);
  late final $FloorsTable floors = $FloorsTable(this);
  late final $SectionsTable sections = $SectionsTable(this);
  late final $SeatsTable seats = $SeatsTable(this);
  late final $ActiveStudentsTable activeStudents = $ActiveStudentsTable(this);
  late final $VisitLogsTable visitLogs = $VisitLogsTable(this);
  late final $PlanPurchasesTable planPurchases = $PlanPurchasesTable(this);
  late final $PlansTable plans = $PlansTable(this);
  late final $PlanSectionsTable planSections = $PlanSectionsTable(this);
  late final $StudentPlanSectionsTable studentPlanSections =
      $StudentPlanSectionsTable(this);
  late final StudentsDao studentsDao = StudentsDao(this as AppDatabase);
  late final ActiveStudentsDao activeStudentsDao = ActiveStudentsDao(
    this as AppDatabase,
  );
  late final PlansDao plansDao = PlansDao(this as AppDatabase);
  late final StudentPlansDao studentPlansDao = StudentPlansDao(
    this as AppDatabase,
  );
  late final VisitLogsDao visitLogsDao = VisitLogsDao(this as AppDatabase);
  late final PlanPurchasesDao planPurchasesDao = PlanPurchasesDao(
    this as AppDatabase,
  );
  late final SeatsDao seatsDao = SeatsDao(this as AppDatabase);
  late final SectionsDao sectionsDao = SectionsDao(this as AppDatabase);
  late final FloorsDao floorsDao = FloorsDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    students,
    studentPlans,
    floors,
    sections,
    seats,
    activeStudents,
    visitLogs,
    planPurchases,
    plans,
    planSections,
    studentPlanSections,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'students',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('student_plans', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'floors',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sections', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'floors',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [TableUpdate('sections', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sections',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('seats', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sections',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [TableUpdate('seats', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'students',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [TableUpdate('active_students', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'student_plans',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [TableUpdate('active_students', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'seats',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [TableUpdate('active_students', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'plans',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('plan_sections', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'plans',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [TableUpdate('plan_sections', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sections',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('plan_sections', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sections',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [TableUpdate('plan_sections', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'student_plans',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('student_plan_sections', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'student_plans',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [TableUpdate('student_plan_sections', kind: UpdateKind.update)],
    ),
  ]);
}

typedef $$StudentsTableCreateCompanionBuilder =
    StudentsCompanion Function({
      Value<String> id,
      required String name,
      Value<int?> age,
      Value<String?> phoneNum,
      Value<DateTime> createdAt,
      Value<DateTime> lastUpdatedAt,
      Value<int> rowid,
    });
typedef $$StudentsTableUpdateCompanionBuilder =
    StudentsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<int?> age,
      Value<String?> phoneNum,
      Value<DateTime> createdAt,
      Value<DateTime> lastUpdatedAt,
      Value<int> rowid,
    });

final class $$StudentsTableReferences
    extends BaseReferences<_$AppDatabase, $StudentsTable, Student> {
  $$StudentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$StudentPlansTable, List<StudentPlan>>
  _studentPlansRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.studentPlans,
    aliasName: 'students__id__student_plans__student_id',
  );

  $$StudentPlansTableProcessedTableManager get studentPlansRefs {
    final manager = $$StudentPlansTableTableManager(
      $_db,
      $_db.studentPlans,
    ).filter((f) => f.studentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_studentPlansRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ActiveStudentsTable, List<ActiveStudent>>
  _activeStudentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.activeStudents,
    aliasName: 'students__id__active_students__id',
  );

  $$ActiveStudentsTableProcessedTableManager get activeStudentsRefs {
    final manager = $$ActiveStudentsTableTableManager(
      $_db,
      $_db.activeStudents,
    ).filter((f) => f.id.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_activeStudentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$StudentsTableFilterComposer
    extends Composer<_$AppDatabase, $StudentsTable> {
  $$StudentsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phoneNum => $composableBuilder(
    column: $table.phoneNum,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> studentPlansRefs(
    Expression<bool> Function($$StudentPlansTableFilterComposer f) f,
  ) {
    final $$StudentPlansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentPlans,
      getReferencedColumn: (t) => t.studentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentPlansTableFilterComposer(
            $db: $db,
            $table: $db.studentPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> activeStudentsRefs(
    Expression<bool> Function($$ActiveStudentsTableFilterComposer f) f,
  ) {
    final $$ActiveStudentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.activeStudents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActiveStudentsTableFilterComposer(
            $db: $db,
            $table: $db.activeStudents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StudentsTableOrderingComposer
    extends Composer<_$AppDatabase, $StudentsTable> {
  $$StudentsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneNum => $composableBuilder(
    column: $table.phoneNum,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StudentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudentsTable> {
  $$StudentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get age =>
      $composableBuilder(column: $table.age, builder: (column) => column);

  GeneratedColumn<String> get phoneNum =>
      $composableBuilder(column: $table.phoneNum, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => column,
  );

  Expression<T> studentPlansRefs<T extends Object>(
    Expression<T> Function($$StudentPlansTableAnnotationComposer a) f,
  ) {
    final $$StudentPlansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentPlans,
      getReferencedColumn: (t) => t.studentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentPlansTableAnnotationComposer(
            $db: $db,
            $table: $db.studentPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> activeStudentsRefs<T extends Object>(
    Expression<T> Function($$ActiveStudentsTableAnnotationComposer a) f,
  ) {
    final $$ActiveStudentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.activeStudents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActiveStudentsTableAnnotationComposer(
            $db: $db,
            $table: $db.activeStudents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StudentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StudentsTable,
          Student,
          $$StudentsTableFilterComposer,
          $$StudentsTableOrderingComposer,
          $$StudentsTableAnnotationComposer,
          $$StudentsTableCreateCompanionBuilder,
          $$StudentsTableUpdateCompanionBuilder,
          (Student, $$StudentsTableReferences),
          Student,
          PrefetchHooks Function({
            bool studentPlansRefs,
            bool activeStudentsRefs,
          })
        > {
  $$StudentsTableTableManager(_$AppDatabase db, $StudentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StudentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int?> age = const Value.absent(),
                Value<String?> phoneNum = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> lastUpdatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StudentsCompanion(
                id: id,
                name: name,
                age: age,
                phoneNum: phoneNum,
                createdAt: createdAt,
                lastUpdatedAt: lastUpdatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String name,
                Value<int?> age = const Value.absent(),
                Value<String?> phoneNum = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> lastUpdatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StudentsCompanion.insert(
                id: id,
                name: name,
                age: age,
                phoneNum: phoneNum,
                createdAt: createdAt,
                lastUpdatedAt: lastUpdatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$StudentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({studentPlansRefs = false, activeStudentsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (studentPlansRefs) db.studentPlans,
                    if (activeStudentsRefs) db.activeStudents,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (studentPlansRefs)
                        await $_getPrefetchedData<
                          Student,
                          $StudentsTable,
                          StudentPlan
                        >(
                          currentTable: table,
                          referencedTable: $$StudentsTableReferences
                              ._studentPlansRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StudentsTableReferences(
                                db,
                                table,
                                p0,
                              ).studentPlansRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.studentId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (activeStudentsRefs)
                        await $_getPrefetchedData<
                          Student,
                          $StudentsTable,
                          ActiveStudent
                        >(
                          currentTable: table,
                          referencedTable: $$StudentsTableReferences
                              ._activeStudentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StudentsTableReferences(
                                db,
                                table,
                                p0,
                              ).activeStudentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) =>
                                  referencedItems.where((e) => e.id == item.id),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$StudentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StudentsTable,
      Student,
      $$StudentsTableFilterComposer,
      $$StudentsTableOrderingComposer,
      $$StudentsTableAnnotationComposer,
      $$StudentsTableCreateCompanionBuilder,
      $$StudentsTableUpdateCompanionBuilder,
      (Student, $$StudentsTableReferences),
      Student,
      PrefetchHooks Function({bool studentPlansRefs, bool activeStudentsRefs})
    >;
typedef $$StudentPlansTableCreateCompanionBuilder =
    StudentPlansCompanion Function({
      Value<String> id,
      required String planName,
      required String studentId,
      required int dailyMinuteLeft,
      required int validityInDays,
      required DateTime expiresAt,
      required int dailyMinuteLimit,
      required DateTime lastDailyResetAt,
      required int price,
      Value<DateTime> purchasedAt,
      Value<int> rowid,
    });
typedef $$StudentPlansTableUpdateCompanionBuilder =
    StudentPlansCompanion Function({
      Value<String> id,
      Value<String> planName,
      Value<String> studentId,
      Value<int> dailyMinuteLeft,
      Value<int> validityInDays,
      Value<DateTime> expiresAt,
      Value<int> dailyMinuteLimit,
      Value<DateTime> lastDailyResetAt,
      Value<int> price,
      Value<DateTime> purchasedAt,
      Value<int> rowid,
    });

final class $$StudentPlansTableReferences
    extends BaseReferences<_$AppDatabase, $StudentPlansTable, StudentPlan> {
  $$StudentPlansTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $StudentsTable _studentIdTable(_$AppDatabase db) =>
      db.students.createAlias('student_plans__student_id__students__id');

  $$StudentsTableProcessedTableManager get studentId {
    final $_column = $_itemColumn<String>('student_id')!;

    final manager = $$StudentsTableTableManager(
      $_db,
      $_db.students,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_studentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ActiveStudentsTable, List<ActiveStudent>>
  _activeStudentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.activeStudents,
    aliasName: 'student_plans__id__active_students__active_plan_id',
  );

  $$ActiveStudentsTableProcessedTableManager get activeStudentsRefs {
    final manager = $$ActiveStudentsTableTableManager(
      $_db,
      $_db.activeStudents,
    ).filter((f) => f.activePlanId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_activeStudentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $StudentPlanSectionsTable,
    List<StudentPlanSection>
  >
  _studentPlanSectionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.studentPlanSections,
        aliasName: 'student_plans__id__student_plan_sections__student_plan_id',
      );

  $$StudentPlanSectionsTableProcessedTableManager get studentPlanSectionsRefs {
    final manager = $$StudentPlanSectionsTableTableManager(
      $_db,
      $_db.studentPlanSections,
    ).filter((f) => f.studentPlanId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _studentPlanSectionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$StudentPlansTableFilterComposer
    extends Composer<_$AppDatabase, $StudentPlansTable> {
  $$StudentPlansTableFilterComposer({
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

  ColumnFilters<String> get planName => $composableBuilder(
    column: $table.planName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyMinuteLeft => $composableBuilder(
    column: $table.dailyMinuteLeft,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get validityInDays => $composableBuilder(
    column: $table.validityInDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyMinuteLimit => $composableBuilder(
    column: $table.dailyMinuteLimit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastDailyResetAt => $composableBuilder(
    column: $table.lastDailyResetAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get purchasedAt => $composableBuilder(
    column: $table.purchasedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$StudentsTableFilterComposer get studentId {
    final $$StudentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.students,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableFilterComposer(
            $db: $db,
            $table: $db.students,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> activeStudentsRefs(
    Expression<bool> Function($$ActiveStudentsTableFilterComposer f) f,
  ) {
    final $$ActiveStudentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.activeStudents,
      getReferencedColumn: (t) => t.activePlanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActiveStudentsTableFilterComposer(
            $db: $db,
            $table: $db.activeStudents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> studentPlanSectionsRefs(
    Expression<bool> Function($$StudentPlanSectionsTableFilterComposer f) f,
  ) {
    final $$StudentPlanSectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentPlanSections,
      getReferencedColumn: (t) => t.studentPlanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentPlanSectionsTableFilterComposer(
            $db: $db,
            $table: $db.studentPlanSections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StudentPlansTableOrderingComposer
    extends Composer<_$AppDatabase, $StudentPlansTable> {
  $$StudentPlansTableOrderingComposer({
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

  ColumnOrderings<String> get planName => $composableBuilder(
    column: $table.planName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyMinuteLeft => $composableBuilder(
    column: $table.dailyMinuteLeft,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get validityInDays => $composableBuilder(
    column: $table.validityInDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyMinuteLimit => $composableBuilder(
    column: $table.dailyMinuteLimit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastDailyResetAt => $composableBuilder(
    column: $table.lastDailyResetAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get purchasedAt => $composableBuilder(
    column: $table.purchasedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$StudentsTableOrderingComposer get studentId {
    final $$StudentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.students,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableOrderingComposer(
            $db: $db,
            $table: $db.students,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudentPlansTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudentPlansTable> {
  $$StudentPlansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get planName =>
      $composableBuilder(column: $table.planName, builder: (column) => column);

  GeneratedColumn<int> get dailyMinuteLeft => $composableBuilder(
    column: $table.dailyMinuteLeft,
    builder: (column) => column,
  );

  GeneratedColumn<int> get validityInDays => $composableBuilder(
    column: $table.validityInDays,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);

  GeneratedColumn<int> get dailyMinuteLimit => $composableBuilder(
    column: $table.dailyMinuteLimit,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastDailyResetAt => $composableBuilder(
    column: $table.lastDailyResetAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<DateTime> get purchasedAt => $composableBuilder(
    column: $table.purchasedAt,
    builder: (column) => column,
  );

  $$StudentsTableAnnotationComposer get studentId {
    final $$StudentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.students,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableAnnotationComposer(
            $db: $db,
            $table: $db.students,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> activeStudentsRefs<T extends Object>(
    Expression<T> Function($$ActiveStudentsTableAnnotationComposer a) f,
  ) {
    final $$ActiveStudentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.activeStudents,
      getReferencedColumn: (t) => t.activePlanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActiveStudentsTableAnnotationComposer(
            $db: $db,
            $table: $db.activeStudents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> studentPlanSectionsRefs<T extends Object>(
    Expression<T> Function($$StudentPlanSectionsTableAnnotationComposer a) f,
  ) {
    final $$StudentPlanSectionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.studentPlanSections,
          getReferencedColumn: (t) => t.studentPlanId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StudentPlanSectionsTableAnnotationComposer(
                $db: $db,
                $table: $db.studentPlanSections,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$StudentPlansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StudentPlansTable,
          StudentPlan,
          $$StudentPlansTableFilterComposer,
          $$StudentPlansTableOrderingComposer,
          $$StudentPlansTableAnnotationComposer,
          $$StudentPlansTableCreateCompanionBuilder,
          $$StudentPlansTableUpdateCompanionBuilder,
          (StudentPlan, $$StudentPlansTableReferences),
          StudentPlan,
          PrefetchHooks Function({
            bool studentId,
            bool activeStudentsRefs,
            bool studentPlanSectionsRefs,
          })
        > {
  $$StudentPlansTableTableManager(_$AppDatabase db, $StudentPlansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudentPlansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudentPlansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StudentPlansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> planName = const Value.absent(),
                Value<String> studentId = const Value.absent(),
                Value<int> dailyMinuteLeft = const Value.absent(),
                Value<int> validityInDays = const Value.absent(),
                Value<DateTime> expiresAt = const Value.absent(),
                Value<int> dailyMinuteLimit = const Value.absent(),
                Value<DateTime> lastDailyResetAt = const Value.absent(),
                Value<int> price = const Value.absent(),
                Value<DateTime> purchasedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StudentPlansCompanion(
                id: id,
                planName: planName,
                studentId: studentId,
                dailyMinuteLeft: dailyMinuteLeft,
                validityInDays: validityInDays,
                expiresAt: expiresAt,
                dailyMinuteLimit: dailyMinuteLimit,
                lastDailyResetAt: lastDailyResetAt,
                price: price,
                purchasedAt: purchasedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String planName,
                required String studentId,
                required int dailyMinuteLeft,
                required int validityInDays,
                required DateTime expiresAt,
                required int dailyMinuteLimit,
                required DateTime lastDailyResetAt,
                required int price,
                Value<DateTime> purchasedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StudentPlansCompanion.insert(
                id: id,
                planName: planName,
                studentId: studentId,
                dailyMinuteLeft: dailyMinuteLeft,
                validityInDays: validityInDays,
                expiresAt: expiresAt,
                dailyMinuteLimit: dailyMinuteLimit,
                lastDailyResetAt: lastDailyResetAt,
                price: price,
                purchasedAt: purchasedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$StudentPlansTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                studentId = false,
                activeStudentsRefs = false,
                studentPlanSectionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (activeStudentsRefs) db.activeStudents,
                    if (studentPlanSectionsRefs) db.studentPlanSections,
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
                        if (studentId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.studentId,
                                    referencedTable:
                                        $$StudentPlansTableReferences
                                            ._studentIdTable(db),
                                    referencedColumn:
                                        $$StudentPlansTableReferences
                                            ._studentIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (activeStudentsRefs)
                        await $_getPrefetchedData<
                          StudentPlan,
                          $StudentPlansTable,
                          ActiveStudent
                        >(
                          currentTable: table,
                          referencedTable: $$StudentPlansTableReferences
                              ._activeStudentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StudentPlansTableReferences(
                                db,
                                table,
                                p0,
                              ).activeStudentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.activePlanId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (studentPlanSectionsRefs)
                        await $_getPrefetchedData<
                          StudentPlan,
                          $StudentPlansTable,
                          StudentPlanSection
                        >(
                          currentTable: table,
                          referencedTable: $$StudentPlansTableReferences
                              ._studentPlanSectionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StudentPlansTableReferences(
                                db,
                                table,
                                p0,
                              ).studentPlanSectionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.studentPlanId == item.id,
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

typedef $$StudentPlansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StudentPlansTable,
      StudentPlan,
      $$StudentPlansTableFilterComposer,
      $$StudentPlansTableOrderingComposer,
      $$StudentPlansTableAnnotationComposer,
      $$StudentPlansTableCreateCompanionBuilder,
      $$StudentPlansTableUpdateCompanionBuilder,
      (StudentPlan, $$StudentPlansTableReferences),
      StudentPlan,
      PrefetchHooks Function({
        bool studentId,
        bool activeStudentsRefs,
        bool studentPlanSectionsRefs,
      })
    >;
typedef $$FloorsTableCreateCompanionBuilder =
    FloorsCompanion Function({
      Value<String> id,
      required String name,
      required int sortIndex,
      required DateTime lastUpdatedAt,
      Value<int> rowid,
    });
typedef $$FloorsTableUpdateCompanionBuilder =
    FloorsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<int> sortIndex,
      Value<DateTime> lastUpdatedAt,
      Value<int> rowid,
    });

final class $$FloorsTableReferences
    extends BaseReferences<_$AppDatabase, $FloorsTable, Floor> {
  $$FloorsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SectionsTable, List<Section>> _sectionsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.sections,
    aliasName: 'floors__id__sections__floor_id',
  );

  $$SectionsTableProcessedTableManager get sectionsRefs {
    final manager = $$SectionsTableTableManager(
      $_db,
      $_db.sections,
    ).filter((f) => f.floorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_sectionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FloorsTableFilterComposer
    extends Composer<_$AppDatabase, $FloorsTable> {
  $$FloorsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortIndex => $composableBuilder(
    column: $table.sortIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> sectionsRefs(
    Expression<bool> Function($$SectionsTableFilterComposer f) f,
  ) {
    final $$SectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sections,
      getReferencedColumn: (t) => t.floorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectionsTableFilterComposer(
            $db: $db,
            $table: $db.sections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FloorsTableOrderingComposer
    extends Composer<_$AppDatabase, $FloorsTable> {
  $$FloorsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortIndex => $composableBuilder(
    column: $table.sortIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FloorsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FloorsTable> {
  $$FloorsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get sortIndex =>
      $composableBuilder(column: $table.sortIndex, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => column,
  );

  Expression<T> sectionsRefs<T extends Object>(
    Expression<T> Function($$SectionsTableAnnotationComposer a) f,
  ) {
    final $$SectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sections,
      getReferencedColumn: (t) => t.floorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FloorsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FloorsTable,
          Floor,
          $$FloorsTableFilterComposer,
          $$FloorsTableOrderingComposer,
          $$FloorsTableAnnotationComposer,
          $$FloorsTableCreateCompanionBuilder,
          $$FloorsTableUpdateCompanionBuilder,
          (Floor, $$FloorsTableReferences),
          Floor,
          PrefetchHooks Function({bool sectionsRefs})
        > {
  $$FloorsTableTableManager(_$AppDatabase db, $FloorsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FloorsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FloorsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FloorsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> sortIndex = const Value.absent(),
                Value<DateTime> lastUpdatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FloorsCompanion(
                id: id,
                name: name,
                sortIndex: sortIndex,
                lastUpdatedAt: lastUpdatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String name,
                required int sortIndex,
                required DateTime lastUpdatedAt,
                Value<int> rowid = const Value.absent(),
              }) => FloorsCompanion.insert(
                id: id,
                name: name,
                sortIndex: sortIndex,
                lastUpdatedAt: lastUpdatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$FloorsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({sectionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (sectionsRefs) db.sections],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (sectionsRefs)
                    await $_getPrefetchedData<Floor, $FloorsTable, Section>(
                      currentTable: table,
                      referencedTable: $$FloorsTableReferences
                          ._sectionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$FloorsTableReferences(db, table, p0).sectionsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.floorId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$FloorsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FloorsTable,
      Floor,
      $$FloorsTableFilterComposer,
      $$FloorsTableOrderingComposer,
      $$FloorsTableAnnotationComposer,
      $$FloorsTableCreateCompanionBuilder,
      $$FloorsTableUpdateCompanionBuilder,
      (Floor, $$FloorsTableReferences),
      Floor,
      PrefetchHooks Function({bool sectionsRefs})
    >;
typedef $$SectionsTableCreateCompanionBuilder =
    SectionsCompanion Function({
      Value<String> id,
      required String floorId,
      required String name,
      required int sortIndex,
      required DateTime lastUpdatedAt,
      Value<int> rowid,
    });
typedef $$SectionsTableUpdateCompanionBuilder =
    SectionsCompanion Function({
      Value<String> id,
      Value<String> floorId,
      Value<String> name,
      Value<int> sortIndex,
      Value<DateTime> lastUpdatedAt,
      Value<int> rowid,
    });

final class $$SectionsTableReferences
    extends BaseReferences<_$AppDatabase, $SectionsTable, Section> {
  $$SectionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $FloorsTable _floorIdTable(_$AppDatabase db) =>
      db.floors.createAlias('sections__floor_id__floors__id');

  $$FloorsTableProcessedTableManager get floorId {
    final $_column = $_itemColumn<String>('floor_id')!;

    final manager = $$FloorsTableTableManager(
      $_db,
      $_db.floors,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_floorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SeatsTable, List<Seat>> _seatsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.seats,
    aliasName: 'sections__id__seats__section_id',
  );

  $$SeatsTableProcessedTableManager get seatsRefs {
    final manager = $$SeatsTableTableManager(
      $_db,
      $_db.seats,
    ).filter((f) => f.sectionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_seatsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PlanSectionsTable, List<PlanSection>>
  _planSectionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.planSections,
    aliasName: 'sections__id__plan_sections__section_id',
  );

  $$PlanSectionsTableProcessedTableManager get planSectionsRefs {
    final manager = $$PlanSectionsTableTableManager(
      $_db,
      $_db.planSections,
    ).filter((f) => f.sectionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_planSectionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $StudentPlanSectionsTable,
    List<StudentPlanSection>
  >
  _studentPlanSectionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.studentPlanSections,
        aliasName: 'sections__id__student_plan_sections__section_id',
      );

  $$StudentPlanSectionsTableProcessedTableManager get studentPlanSectionsRefs {
    final manager = $$StudentPlanSectionsTableTableManager(
      $_db,
      $_db.studentPlanSections,
    ).filter((f) => f.sectionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _studentPlanSectionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SectionsTableFilterComposer
    extends Composer<_$AppDatabase, $SectionsTable> {
  $$SectionsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortIndex => $composableBuilder(
    column: $table.sortIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$FloorsTableFilterComposer get floorId {
    final $$FloorsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.floorId,
      referencedTable: $db.floors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FloorsTableFilterComposer(
            $db: $db,
            $table: $db.floors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> seatsRefs(
    Expression<bool> Function($$SeatsTableFilterComposer f) f,
  ) {
    final $$SeatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.seats,
      getReferencedColumn: (t) => t.sectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SeatsTableFilterComposer(
            $db: $db,
            $table: $db.seats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> planSectionsRefs(
    Expression<bool> Function($$PlanSectionsTableFilterComposer f) f,
  ) {
    final $$PlanSectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.planSections,
      getReferencedColumn: (t) => t.sectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanSectionsTableFilterComposer(
            $db: $db,
            $table: $db.planSections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> studentPlanSectionsRefs(
    Expression<bool> Function($$StudentPlanSectionsTableFilterComposer f) f,
  ) {
    final $$StudentPlanSectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.studentPlanSections,
      getReferencedColumn: (t) => t.sectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentPlanSectionsTableFilterComposer(
            $db: $db,
            $table: $db.studentPlanSections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SectionsTableOrderingComposer
    extends Composer<_$AppDatabase, $SectionsTable> {
  $$SectionsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortIndex => $composableBuilder(
    column: $table.sortIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$FloorsTableOrderingComposer get floorId {
    final $$FloorsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.floorId,
      referencedTable: $db.floors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FloorsTableOrderingComposer(
            $db: $db,
            $table: $db.floors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SectionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SectionsTable> {
  $$SectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get sortIndex =>
      $composableBuilder(column: $table.sortIndex, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => column,
  );

  $$FloorsTableAnnotationComposer get floorId {
    final $$FloorsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.floorId,
      referencedTable: $db.floors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FloorsTableAnnotationComposer(
            $db: $db,
            $table: $db.floors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> seatsRefs<T extends Object>(
    Expression<T> Function($$SeatsTableAnnotationComposer a) f,
  ) {
    final $$SeatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.seats,
      getReferencedColumn: (t) => t.sectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SeatsTableAnnotationComposer(
            $db: $db,
            $table: $db.seats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> planSectionsRefs<T extends Object>(
    Expression<T> Function($$PlanSectionsTableAnnotationComposer a) f,
  ) {
    final $$PlanSectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.planSections,
      getReferencedColumn: (t) => t.sectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanSectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.planSections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> studentPlanSectionsRefs<T extends Object>(
    Expression<T> Function($$StudentPlanSectionsTableAnnotationComposer a) f,
  ) {
    final $$StudentPlanSectionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.studentPlanSections,
          getReferencedColumn: (t) => t.sectionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StudentPlanSectionsTableAnnotationComposer(
                $db: $db,
                $table: $db.studentPlanSections,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SectionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SectionsTable,
          Section,
          $$SectionsTableFilterComposer,
          $$SectionsTableOrderingComposer,
          $$SectionsTableAnnotationComposer,
          $$SectionsTableCreateCompanionBuilder,
          $$SectionsTableUpdateCompanionBuilder,
          (Section, $$SectionsTableReferences),
          Section,
          PrefetchHooks Function({
            bool floorId,
            bool seatsRefs,
            bool planSectionsRefs,
            bool studentPlanSectionsRefs,
          })
        > {
  $$SectionsTableTableManager(_$AppDatabase db, $SectionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SectionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SectionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> floorId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> sortIndex = const Value.absent(),
                Value<DateTime> lastUpdatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SectionsCompanion(
                id: id,
                floorId: floorId,
                name: name,
                sortIndex: sortIndex,
                lastUpdatedAt: lastUpdatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String floorId,
                required String name,
                required int sortIndex,
                required DateTime lastUpdatedAt,
                Value<int> rowid = const Value.absent(),
              }) => SectionsCompanion.insert(
                id: id,
                floorId: floorId,
                name: name,
                sortIndex: sortIndex,
                lastUpdatedAt: lastUpdatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SectionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                floorId = false,
                seatsRefs = false,
                planSectionsRefs = false,
                studentPlanSectionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (seatsRefs) db.seats,
                    if (planSectionsRefs) db.planSections,
                    if (studentPlanSectionsRefs) db.studentPlanSections,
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
                        if (floorId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.floorId,
                                    referencedTable: $$SectionsTableReferences
                                        ._floorIdTable(db),
                                    referencedColumn: $$SectionsTableReferences
                                        ._floorIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (seatsRefs)
                        await $_getPrefetchedData<
                          Section,
                          $SectionsTable,
                          Seat
                        >(
                          currentTable: table,
                          referencedTable: $$SectionsTableReferences
                              ._seatsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SectionsTableReferences(
                                db,
                                table,
                                p0,
                              ).seatsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sectionId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (planSectionsRefs)
                        await $_getPrefetchedData<
                          Section,
                          $SectionsTable,
                          PlanSection
                        >(
                          currentTable: table,
                          referencedTable: $$SectionsTableReferences
                              ._planSectionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SectionsTableReferences(
                                db,
                                table,
                                p0,
                              ).planSectionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sectionId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (studentPlanSectionsRefs)
                        await $_getPrefetchedData<
                          Section,
                          $SectionsTable,
                          StudentPlanSection
                        >(
                          currentTable: table,
                          referencedTable: $$SectionsTableReferences
                              ._studentPlanSectionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SectionsTableReferences(
                                db,
                                table,
                                p0,
                              ).studentPlanSectionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sectionId == item.id,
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

typedef $$SectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SectionsTable,
      Section,
      $$SectionsTableFilterComposer,
      $$SectionsTableOrderingComposer,
      $$SectionsTableAnnotationComposer,
      $$SectionsTableCreateCompanionBuilder,
      $$SectionsTableUpdateCompanionBuilder,
      (Section, $$SectionsTableReferences),
      Section,
      PrefetchHooks Function({
        bool floorId,
        bool seatsRefs,
        bool planSectionsRefs,
        bool studentPlanSectionsRefs,
      })
    >;
typedef $$SeatsTableCreateCompanionBuilder =
    SeatsCompanion Function({
      Value<String> id,
      required String sectionId,
      required String name,
      required int sortIndex,
      required DateTime lastUpdatedAt,
      Value<int> rowid,
    });
typedef $$SeatsTableUpdateCompanionBuilder =
    SeatsCompanion Function({
      Value<String> id,
      Value<String> sectionId,
      Value<String> name,
      Value<int> sortIndex,
      Value<DateTime> lastUpdatedAt,
      Value<int> rowid,
    });

final class $$SeatsTableReferences
    extends BaseReferences<_$AppDatabase, $SeatsTable, Seat> {
  $$SeatsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SectionsTable _sectionIdTable(_$AppDatabase db) =>
      db.sections.createAlias('seats__section_id__sections__id');

  $$SectionsTableProcessedTableManager get sectionId {
    final $_column = $_itemColumn<String>('section_id')!;

    final manager = $$SectionsTableTableManager(
      $_db,
      $_db.sections,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ActiveStudentsTable, List<ActiveStudent>>
  _activeStudentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.activeStudents,
    aliasName: 'seats__id__active_students__seat_id',
  );

  $$ActiveStudentsTableProcessedTableManager get activeStudentsRefs {
    final manager = $$ActiveStudentsTableTableManager(
      $_db,
      $_db.activeStudents,
    ).filter((f) => f.seatId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_activeStudentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SeatsTableFilterComposer extends Composer<_$AppDatabase, $SeatsTable> {
  $$SeatsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortIndex => $composableBuilder(
    column: $table.sortIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SectionsTableFilterComposer get sectionId {
    final $$SectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectionId,
      referencedTable: $db.sections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectionsTableFilterComposer(
            $db: $db,
            $table: $db.sections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> activeStudentsRefs(
    Expression<bool> Function($$ActiveStudentsTableFilterComposer f) f,
  ) {
    final $$ActiveStudentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.activeStudents,
      getReferencedColumn: (t) => t.seatId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActiveStudentsTableFilterComposer(
            $db: $db,
            $table: $db.activeStudents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SeatsTableOrderingComposer
    extends Composer<_$AppDatabase, $SeatsTable> {
  $$SeatsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortIndex => $composableBuilder(
    column: $table.sortIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SectionsTableOrderingComposer get sectionId {
    final $$SectionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectionId,
      referencedTable: $db.sections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectionsTableOrderingComposer(
            $db: $db,
            $table: $db.sections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SeatsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SeatsTable> {
  $$SeatsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get sortIndex =>
      $composableBuilder(column: $table.sortIndex, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUpdatedAt => $composableBuilder(
    column: $table.lastUpdatedAt,
    builder: (column) => column,
  );

  $$SectionsTableAnnotationComposer get sectionId {
    final $$SectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectionId,
      referencedTable: $db.sections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> activeStudentsRefs<T extends Object>(
    Expression<T> Function($$ActiveStudentsTableAnnotationComposer a) f,
  ) {
    final $$ActiveStudentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.activeStudents,
      getReferencedColumn: (t) => t.seatId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActiveStudentsTableAnnotationComposer(
            $db: $db,
            $table: $db.activeStudents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SeatsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SeatsTable,
          Seat,
          $$SeatsTableFilterComposer,
          $$SeatsTableOrderingComposer,
          $$SeatsTableAnnotationComposer,
          $$SeatsTableCreateCompanionBuilder,
          $$SeatsTableUpdateCompanionBuilder,
          (Seat, $$SeatsTableReferences),
          Seat,
          PrefetchHooks Function({bool sectionId, bool activeStudentsRefs})
        > {
  $$SeatsTableTableManager(_$AppDatabase db, $SeatsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SeatsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SeatsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SeatsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sectionId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> sortIndex = const Value.absent(),
                Value<DateTime> lastUpdatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SeatsCompanion(
                id: id,
                sectionId: sectionId,
                name: name,
                sortIndex: sortIndex,
                lastUpdatedAt: lastUpdatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String sectionId,
                required String name,
                required int sortIndex,
                required DateTime lastUpdatedAt,
                Value<int> rowid = const Value.absent(),
              }) => SeatsCompanion.insert(
                id: id,
                sectionId: sectionId,
                name: name,
                sortIndex: sortIndex,
                lastUpdatedAt: lastUpdatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$SeatsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({sectionId = false, activeStudentsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (activeStudentsRefs) db.activeStudents,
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
                        if (sectionId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.sectionId,
                                    referencedTable: $$SeatsTableReferences
                                        ._sectionIdTable(db),
                                    referencedColumn: $$SeatsTableReferences
                                        ._sectionIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (activeStudentsRefs)
                        await $_getPrefetchedData<
                          Seat,
                          $SeatsTable,
                          ActiveStudent
                        >(
                          currentTable: table,
                          referencedTable: $$SeatsTableReferences
                              ._activeStudentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SeatsTableReferences(
                                db,
                                table,
                                p0,
                              ).activeStudentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.seatId == item.id,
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

typedef $$SeatsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SeatsTable,
      Seat,
      $$SeatsTableFilterComposer,
      $$SeatsTableOrderingComposer,
      $$SeatsTableAnnotationComposer,
      $$SeatsTableCreateCompanionBuilder,
      $$SeatsTableUpdateCompanionBuilder,
      (Seat, $$SeatsTableReferences),
      Seat,
      PrefetchHooks Function({bool sectionId, bool activeStudentsRefs})
    >;
typedef $$ActiveStudentsTableCreateCompanionBuilder =
    ActiveStudentsCompanion Function({
      required String id,
      required String activePlanId,
      Value<DateTime> enteredAt,
      Value<DateTime> currentPlanStartedAt,
      required String seatId,
      Value<int> rowid,
    });
typedef $$ActiveStudentsTableUpdateCompanionBuilder =
    ActiveStudentsCompanion Function({
      Value<String> id,
      Value<String> activePlanId,
      Value<DateTime> enteredAt,
      Value<DateTime> currentPlanStartedAt,
      Value<String> seatId,
      Value<int> rowid,
    });

final class $$ActiveStudentsTableReferences
    extends BaseReferences<_$AppDatabase, $ActiveStudentsTable, ActiveStudent> {
  $$ActiveStudentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $StudentsTable _idTable(_$AppDatabase db) =>
      db.students.createAlias('active_students__id__students__id');

  $$StudentsTableProcessedTableManager get id {
    final $_column = $_itemColumn<String>('id')!;

    final manager = $$StudentsTableTableManager(
      $_db,
      $_db.students,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_idTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $StudentPlansTable _activePlanIdTable(_$AppDatabase db) => db
      .studentPlans
      .createAlias('active_students__active_plan_id__student_plans__id');

  $$StudentPlansTableProcessedTableManager get activePlanId {
    final $_column = $_itemColumn<String>('active_plan_id')!;

    final manager = $$StudentPlansTableTableManager(
      $_db,
      $_db.studentPlans,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_activePlanIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SeatsTable _seatIdTable(_$AppDatabase db) =>
      db.seats.createAlias('active_students__seat_id__seats__id');

  $$SeatsTableProcessedTableManager get seatId {
    final $_column = $_itemColumn<String>('seat_id')!;

    final manager = $$SeatsTableTableManager(
      $_db,
      $_db.seats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_seatIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ActiveStudentsTableFilterComposer
    extends Composer<_$AppDatabase, $ActiveStudentsTable> {
  $$ActiveStudentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get enteredAt => $composableBuilder(
    column: $table.enteredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get currentPlanStartedAt => $composableBuilder(
    column: $table.currentPlanStartedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$StudentsTableFilterComposer get id {
    final $$StudentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.students,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableFilterComposer(
            $db: $db,
            $table: $db.students,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$StudentPlansTableFilterComposer get activePlanId {
    final $$StudentPlansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.activePlanId,
      referencedTable: $db.studentPlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentPlansTableFilterComposer(
            $db: $db,
            $table: $db.studentPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SeatsTableFilterComposer get seatId {
    final $$SeatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.seatId,
      referencedTable: $db.seats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SeatsTableFilterComposer(
            $db: $db,
            $table: $db.seats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ActiveStudentsTableOrderingComposer
    extends Composer<_$AppDatabase, $ActiveStudentsTable> {
  $$ActiveStudentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get enteredAt => $composableBuilder(
    column: $table.enteredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get currentPlanStartedAt => $composableBuilder(
    column: $table.currentPlanStartedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$StudentsTableOrderingComposer get id {
    final $$StudentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.students,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableOrderingComposer(
            $db: $db,
            $table: $db.students,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$StudentPlansTableOrderingComposer get activePlanId {
    final $$StudentPlansTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.activePlanId,
      referencedTable: $db.studentPlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentPlansTableOrderingComposer(
            $db: $db,
            $table: $db.studentPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SeatsTableOrderingComposer get seatId {
    final $$SeatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.seatId,
      referencedTable: $db.seats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SeatsTableOrderingComposer(
            $db: $db,
            $table: $db.seats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ActiveStudentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ActiveStudentsTable> {
  $$ActiveStudentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get enteredAt =>
      $composableBuilder(column: $table.enteredAt, builder: (column) => column);

  GeneratedColumn<DateTime> get currentPlanStartedAt => $composableBuilder(
    column: $table.currentPlanStartedAt,
    builder: (column) => column,
  );

  $$StudentsTableAnnotationComposer get id {
    final $$StudentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.students,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentsTableAnnotationComposer(
            $db: $db,
            $table: $db.students,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$StudentPlansTableAnnotationComposer get activePlanId {
    final $$StudentPlansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.activePlanId,
      referencedTable: $db.studentPlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentPlansTableAnnotationComposer(
            $db: $db,
            $table: $db.studentPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SeatsTableAnnotationComposer get seatId {
    final $$SeatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.seatId,
      referencedTable: $db.seats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SeatsTableAnnotationComposer(
            $db: $db,
            $table: $db.seats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ActiveStudentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ActiveStudentsTable,
          ActiveStudent,
          $$ActiveStudentsTableFilterComposer,
          $$ActiveStudentsTableOrderingComposer,
          $$ActiveStudentsTableAnnotationComposer,
          $$ActiveStudentsTableCreateCompanionBuilder,
          $$ActiveStudentsTableUpdateCompanionBuilder,
          (ActiveStudent, $$ActiveStudentsTableReferences),
          ActiveStudent,
          PrefetchHooks Function({bool id, bool activePlanId, bool seatId})
        > {
  $$ActiveStudentsTableTableManager(
    _$AppDatabase db,
    $ActiveStudentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActiveStudentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ActiveStudentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ActiveStudentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> activePlanId = const Value.absent(),
                Value<DateTime> enteredAt = const Value.absent(),
                Value<DateTime> currentPlanStartedAt = const Value.absent(),
                Value<String> seatId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ActiveStudentsCompanion(
                id: id,
                activePlanId: activePlanId,
                enteredAt: enteredAt,
                currentPlanStartedAt: currentPlanStartedAt,
                seatId: seatId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String activePlanId,
                Value<DateTime> enteredAt = const Value.absent(),
                Value<DateTime> currentPlanStartedAt = const Value.absent(),
                required String seatId,
                Value<int> rowid = const Value.absent(),
              }) => ActiveStudentsCompanion.insert(
                id: id,
                activePlanId: activePlanId,
                enteredAt: enteredAt,
                currentPlanStartedAt: currentPlanStartedAt,
                seatId: seatId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ActiveStudentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({id = false, activePlanId = false, seatId = false}) {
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
                        if (id) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.id,
                                    referencedTable:
                                        $$ActiveStudentsTableReferences
                                            ._idTable(db),
                                    referencedColumn:
                                        $$ActiveStudentsTableReferences
                                            ._idTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (activePlanId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.activePlanId,
                                    referencedTable:
                                        $$ActiveStudentsTableReferences
                                            ._activePlanIdTable(db),
                                    referencedColumn:
                                        $$ActiveStudentsTableReferences
                                            ._activePlanIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (seatId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.seatId,
                                    referencedTable:
                                        $$ActiveStudentsTableReferences
                                            ._seatIdTable(db),
                                    referencedColumn:
                                        $$ActiveStudentsTableReferences
                                            ._seatIdTable(db)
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

typedef $$ActiveStudentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ActiveStudentsTable,
      ActiveStudent,
      $$ActiveStudentsTableFilterComposer,
      $$ActiveStudentsTableOrderingComposer,
      $$ActiveStudentsTableAnnotationComposer,
      $$ActiveStudentsTableCreateCompanionBuilder,
      $$ActiveStudentsTableUpdateCompanionBuilder,
      (ActiveStudent, $$ActiveStudentsTableReferences),
      ActiveStudent,
      PrefetchHooks Function({bool id, bool activePlanId, bool seatId})
    >;
typedef $$VisitLogsTableCreateCompanionBuilder =
    VisitLogsCompanion Function({
      required String studentId,
      required String studentName,
      Value<DateTime> time,
      required StudentActionType actionType,
      Value<int> rowid,
    });
typedef $$VisitLogsTableUpdateCompanionBuilder =
    VisitLogsCompanion Function({
      Value<String> studentId,
      Value<String> studentName,
      Value<DateTime> time,
      Value<StudentActionType> actionType,
      Value<int> rowid,
    });

class $$VisitLogsTableFilterComposer
    extends Composer<_$AppDatabase, $VisitLogsTable> {
  $$VisitLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get studentId => $composableBuilder(
    column: $table.studentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get studentName => $composableBuilder(
    column: $table.studentName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get time => $composableBuilder(
    column: $table.time,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<StudentActionType, StudentActionType, String>
  get actionType => $composableBuilder(
    column: $table.actionType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$VisitLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $VisitLogsTable> {
  $$VisitLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get studentId => $composableBuilder(
    column: $table.studentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get studentName => $composableBuilder(
    column: $table.studentName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get time => $composableBuilder(
    column: $table.time,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actionType => $composableBuilder(
    column: $table.actionType,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VisitLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VisitLogsTable> {
  $$VisitLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get studentId =>
      $composableBuilder(column: $table.studentId, builder: (column) => column);

  GeneratedColumn<String> get studentName => $composableBuilder(
    column: $table.studentName,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get time =>
      $composableBuilder(column: $table.time, builder: (column) => column);

  GeneratedColumnWithTypeConverter<StudentActionType, String> get actionType =>
      $composableBuilder(
        column: $table.actionType,
        builder: (column) => column,
      );
}

class $$VisitLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VisitLogsTable,
          VisitLog,
          $$VisitLogsTableFilterComposer,
          $$VisitLogsTableOrderingComposer,
          $$VisitLogsTableAnnotationComposer,
          $$VisitLogsTableCreateCompanionBuilder,
          $$VisitLogsTableUpdateCompanionBuilder,
          (VisitLog, BaseReferences<_$AppDatabase, $VisitLogsTable, VisitLog>),
          VisitLog,
          PrefetchHooks Function()
        > {
  $$VisitLogsTableTableManager(_$AppDatabase db, $VisitLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VisitLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VisitLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VisitLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> studentId = const Value.absent(),
                Value<String> studentName = const Value.absent(),
                Value<DateTime> time = const Value.absent(),
                Value<StudentActionType> actionType = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VisitLogsCompanion(
                studentId: studentId,
                studentName: studentName,
                time: time,
                actionType: actionType,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String studentId,
                required String studentName,
                Value<DateTime> time = const Value.absent(),
                required StudentActionType actionType,
                Value<int> rowid = const Value.absent(),
              }) => VisitLogsCompanion.insert(
                studentId: studentId,
                studentName: studentName,
                time: time,
                actionType: actionType,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VisitLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VisitLogsTable,
      VisitLog,
      $$VisitLogsTableFilterComposer,
      $$VisitLogsTableOrderingComposer,
      $$VisitLogsTableAnnotationComposer,
      $$VisitLogsTableCreateCompanionBuilder,
      $$VisitLogsTableUpdateCompanionBuilder,
      (VisitLog, BaseReferences<_$AppDatabase, $VisitLogsTable, VisitLog>),
      VisitLog,
      PrefetchHooks Function()
    >;
typedef $$PlanPurchasesTableCreateCompanionBuilder =
    PlanPurchasesCompanion Function({
      required String studentId,
      required String snapshotStudentName,
      required String snapshotPlanName,
      Value<DateTime> purchasedAt,
      required int validityInDays,
      required int dailyMinuteLimit,
      required int price,
      required bool isReactivated,
      Value<int> rowid,
    });
typedef $$PlanPurchasesTableUpdateCompanionBuilder =
    PlanPurchasesCompanion Function({
      Value<String> studentId,
      Value<String> snapshotStudentName,
      Value<String> snapshotPlanName,
      Value<DateTime> purchasedAt,
      Value<int> validityInDays,
      Value<int> dailyMinuteLimit,
      Value<int> price,
      Value<bool> isReactivated,
      Value<int> rowid,
    });

class $$PlanPurchasesTableFilterComposer
    extends Composer<_$AppDatabase, $PlanPurchasesTable> {
  $$PlanPurchasesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get studentId => $composableBuilder(
    column: $table.studentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get snapshotStudentName => $composableBuilder(
    column: $table.snapshotStudentName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get snapshotPlanName => $composableBuilder(
    column: $table.snapshotPlanName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get purchasedAt => $composableBuilder(
    column: $table.purchasedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get validityInDays => $composableBuilder(
    column: $table.validityInDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyMinuteLimit => $composableBuilder(
    column: $table.dailyMinuteLimit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isReactivated => $composableBuilder(
    column: $table.isReactivated,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PlanPurchasesTableOrderingComposer
    extends Composer<_$AppDatabase, $PlanPurchasesTable> {
  $$PlanPurchasesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get studentId => $composableBuilder(
    column: $table.studentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get snapshotStudentName => $composableBuilder(
    column: $table.snapshotStudentName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get snapshotPlanName => $composableBuilder(
    column: $table.snapshotPlanName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get purchasedAt => $composableBuilder(
    column: $table.purchasedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get validityInDays => $composableBuilder(
    column: $table.validityInDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyMinuteLimit => $composableBuilder(
    column: $table.dailyMinuteLimit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isReactivated => $composableBuilder(
    column: $table.isReactivated,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlanPurchasesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlanPurchasesTable> {
  $$PlanPurchasesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get studentId =>
      $composableBuilder(column: $table.studentId, builder: (column) => column);

  GeneratedColumn<String> get snapshotStudentName => $composableBuilder(
    column: $table.snapshotStudentName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get snapshotPlanName => $composableBuilder(
    column: $table.snapshotPlanName,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get purchasedAt => $composableBuilder(
    column: $table.purchasedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get validityInDays => $composableBuilder(
    column: $table.validityInDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dailyMinuteLimit => $composableBuilder(
    column: $table.dailyMinuteLimit,
    builder: (column) => column,
  );

  GeneratedColumn<int> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<bool> get isReactivated => $composableBuilder(
    column: $table.isReactivated,
    builder: (column) => column,
  );
}

class $$PlanPurchasesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlanPurchasesTable,
          PlanPurchase,
          $$PlanPurchasesTableFilterComposer,
          $$PlanPurchasesTableOrderingComposer,
          $$PlanPurchasesTableAnnotationComposer,
          $$PlanPurchasesTableCreateCompanionBuilder,
          $$PlanPurchasesTableUpdateCompanionBuilder,
          (
            PlanPurchase,
            BaseReferences<_$AppDatabase, $PlanPurchasesTable, PlanPurchase>,
          ),
          PlanPurchase,
          PrefetchHooks Function()
        > {
  $$PlanPurchasesTableTableManager(_$AppDatabase db, $PlanPurchasesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlanPurchasesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlanPurchasesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlanPurchasesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> studentId = const Value.absent(),
                Value<String> snapshotStudentName = const Value.absent(),
                Value<String> snapshotPlanName = const Value.absent(),
                Value<DateTime> purchasedAt = const Value.absent(),
                Value<int> validityInDays = const Value.absent(),
                Value<int> dailyMinuteLimit = const Value.absent(),
                Value<int> price = const Value.absent(),
                Value<bool> isReactivated = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlanPurchasesCompanion(
                studentId: studentId,
                snapshotStudentName: snapshotStudentName,
                snapshotPlanName: snapshotPlanName,
                purchasedAt: purchasedAt,
                validityInDays: validityInDays,
                dailyMinuteLimit: dailyMinuteLimit,
                price: price,
                isReactivated: isReactivated,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String studentId,
                required String snapshotStudentName,
                required String snapshotPlanName,
                Value<DateTime> purchasedAt = const Value.absent(),
                required int validityInDays,
                required int dailyMinuteLimit,
                required int price,
                required bool isReactivated,
                Value<int> rowid = const Value.absent(),
              }) => PlanPurchasesCompanion.insert(
                studentId: studentId,
                snapshotStudentName: snapshotStudentName,
                snapshotPlanName: snapshotPlanName,
                purchasedAt: purchasedAt,
                validityInDays: validityInDays,
                dailyMinuteLimit: dailyMinuteLimit,
                price: price,
                isReactivated: isReactivated,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PlanPurchasesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlanPurchasesTable,
      PlanPurchase,
      $$PlanPurchasesTableFilterComposer,
      $$PlanPurchasesTableOrderingComposer,
      $$PlanPurchasesTableAnnotationComposer,
      $$PlanPurchasesTableCreateCompanionBuilder,
      $$PlanPurchasesTableUpdateCompanionBuilder,
      (
        PlanPurchase,
        BaseReferences<_$AppDatabase, $PlanPurchasesTable, PlanPurchase>,
      ),
      PlanPurchase,
      PrefetchHooks Function()
    >;
typedef $$PlansTableCreateCompanionBuilder =
    PlansCompanion Function({
      Value<String> id,
      required String name,
      required int price,
      Value<int?> validityInDays,
      Value<int?> dailyMinuteLimit,
      Value<int> rowid,
    });
typedef $$PlansTableUpdateCompanionBuilder =
    PlansCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<int> price,
      Value<int?> validityInDays,
      Value<int?> dailyMinuteLimit,
      Value<int> rowid,
    });

final class $$PlansTableReferences
    extends BaseReferences<_$AppDatabase, $PlansTable, Plan> {
  $$PlansTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PlanSectionsTable, List<PlanSection>>
  _planSectionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.planSections,
    aliasName: 'plans__id__plan_sections__plan_id',
  );

  $$PlanSectionsTableProcessedTableManager get planSectionsRefs {
    final manager = $$PlanSectionsTableTableManager(
      $_db,
      $_db.planSections,
    ).filter((f) => f.planId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_planSectionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PlansTableFilterComposer extends Composer<_$AppDatabase, $PlansTable> {
  $$PlansTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get validityInDays => $composableBuilder(
    column: $table.validityInDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyMinuteLimit => $composableBuilder(
    column: $table.dailyMinuteLimit,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> planSectionsRefs(
    Expression<bool> Function($$PlanSectionsTableFilterComposer f) f,
  ) {
    final $$PlanSectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.planSections,
      getReferencedColumn: (t) => t.planId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanSectionsTableFilterComposer(
            $db: $db,
            $table: $db.planSections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PlansTableOrderingComposer
    extends Composer<_$AppDatabase, $PlansTable> {
  $$PlansTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get validityInDays => $composableBuilder(
    column: $table.validityInDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyMinuteLimit => $composableBuilder(
    column: $table.dailyMinuteLimit,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlansTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlansTable> {
  $$PlansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<int> get validityInDays => $composableBuilder(
    column: $table.validityInDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dailyMinuteLimit => $composableBuilder(
    column: $table.dailyMinuteLimit,
    builder: (column) => column,
  );

  Expression<T> planSectionsRefs<T extends Object>(
    Expression<T> Function($$PlanSectionsTableAnnotationComposer a) f,
  ) {
    final $$PlanSectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.planSections,
      getReferencedColumn: (t) => t.planId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanSectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.planSections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PlansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlansTable,
          Plan,
          $$PlansTableFilterComposer,
          $$PlansTableOrderingComposer,
          $$PlansTableAnnotationComposer,
          $$PlansTableCreateCompanionBuilder,
          $$PlansTableUpdateCompanionBuilder,
          (Plan, $$PlansTableReferences),
          Plan,
          PrefetchHooks Function({bool planSectionsRefs})
        > {
  $$PlansTableTableManager(_$AppDatabase db, $PlansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> price = const Value.absent(),
                Value<int?> validityInDays = const Value.absent(),
                Value<int?> dailyMinuteLimit = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlansCompanion(
                id: id,
                name: name,
                price: price,
                validityInDays: validityInDays,
                dailyMinuteLimit: dailyMinuteLimit,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String name,
                required int price,
                Value<int?> validityInDays = const Value.absent(),
                Value<int?> dailyMinuteLimit = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlansCompanion.insert(
                id: id,
                name: name,
                price: price,
                validityInDays: validityInDays,
                dailyMinuteLimit: dailyMinuteLimit,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$PlansTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({planSectionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (planSectionsRefs) db.planSections],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (planSectionsRefs)
                    await $_getPrefetchedData<Plan, $PlansTable, PlanSection>(
                      currentTable: table,
                      referencedTable: $$PlansTableReferences
                          ._planSectionsRefsTable(db),
                      managerFromTypedResult: (p0) => $$PlansTableReferences(
                        db,
                        table,
                        p0,
                      ).planSectionsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.planId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PlansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlansTable,
      Plan,
      $$PlansTableFilterComposer,
      $$PlansTableOrderingComposer,
      $$PlansTableAnnotationComposer,
      $$PlansTableCreateCompanionBuilder,
      $$PlansTableUpdateCompanionBuilder,
      (Plan, $$PlansTableReferences),
      Plan,
      PrefetchHooks Function({bool planSectionsRefs})
    >;
typedef $$PlanSectionsTableCreateCompanionBuilder =
    PlanSectionsCompanion Function({
      required String planId,
      required String sectionId,
      Value<int> rowid,
    });
typedef $$PlanSectionsTableUpdateCompanionBuilder =
    PlanSectionsCompanion Function({
      Value<String> planId,
      Value<String> sectionId,
      Value<int> rowid,
    });

final class $$PlanSectionsTableReferences
    extends BaseReferences<_$AppDatabase, $PlanSectionsTable, PlanSection> {
  $$PlanSectionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PlansTable _planIdTable(_$AppDatabase db) =>
      db.plans.createAlias('plan_sections__plan_id__plans__id');

  $$PlansTableProcessedTableManager get planId {
    final $_column = $_itemColumn<String>('plan_id')!;

    final manager = $$PlansTableTableManager(
      $_db,
      $_db.plans,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_planIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SectionsTable _sectionIdTable(_$AppDatabase db) =>
      db.sections.createAlias('plan_sections__section_id__sections__id');

  $$SectionsTableProcessedTableManager get sectionId {
    final $_column = $_itemColumn<String>('section_id')!;

    final manager = $$SectionsTableTableManager(
      $_db,
      $_db.sections,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PlanSectionsTableFilterComposer
    extends Composer<_$AppDatabase, $PlanSectionsTable> {
  $$PlanSectionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$PlansTableFilterComposer get planId {
    final $$PlansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planId,
      referencedTable: $db.plans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlansTableFilterComposer(
            $db: $db,
            $table: $db.plans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SectionsTableFilterComposer get sectionId {
    final $$SectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectionId,
      referencedTable: $db.sections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectionsTableFilterComposer(
            $db: $db,
            $table: $db.sections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlanSectionsTableOrderingComposer
    extends Composer<_$AppDatabase, $PlanSectionsTable> {
  $$PlanSectionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$PlansTableOrderingComposer get planId {
    final $$PlansTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planId,
      referencedTable: $db.plans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlansTableOrderingComposer(
            $db: $db,
            $table: $db.plans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SectionsTableOrderingComposer get sectionId {
    final $$SectionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectionId,
      referencedTable: $db.sections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectionsTableOrderingComposer(
            $db: $db,
            $table: $db.sections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlanSectionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlanSectionsTable> {
  $$PlanSectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$PlansTableAnnotationComposer get planId {
    final $$PlansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planId,
      referencedTable: $db.plans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlansTableAnnotationComposer(
            $db: $db,
            $table: $db.plans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SectionsTableAnnotationComposer get sectionId {
    final $$SectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectionId,
      referencedTable: $db.sections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlanSectionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlanSectionsTable,
          PlanSection,
          $$PlanSectionsTableFilterComposer,
          $$PlanSectionsTableOrderingComposer,
          $$PlanSectionsTableAnnotationComposer,
          $$PlanSectionsTableCreateCompanionBuilder,
          $$PlanSectionsTableUpdateCompanionBuilder,
          (PlanSection, $$PlanSectionsTableReferences),
          PlanSection,
          PrefetchHooks Function({bool planId, bool sectionId})
        > {
  $$PlanSectionsTableTableManager(_$AppDatabase db, $PlanSectionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlanSectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlanSectionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlanSectionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> planId = const Value.absent(),
                Value<String> sectionId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlanSectionsCompanion(
                planId: planId,
                sectionId: sectionId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String planId,
                required String sectionId,
                Value<int> rowid = const Value.absent(),
              }) => PlanSectionsCompanion.insert(
                planId: planId,
                sectionId: sectionId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PlanSectionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({planId = false, sectionId = false}) {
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
                    if (planId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.planId,
                                referencedTable: $$PlanSectionsTableReferences
                                    ._planIdTable(db),
                                referencedColumn: $$PlanSectionsTableReferences
                                    ._planIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (sectionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sectionId,
                                referencedTable: $$PlanSectionsTableReferences
                                    ._sectionIdTable(db),
                                referencedColumn: $$PlanSectionsTableReferences
                                    ._sectionIdTable(db)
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

typedef $$PlanSectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlanSectionsTable,
      PlanSection,
      $$PlanSectionsTableFilterComposer,
      $$PlanSectionsTableOrderingComposer,
      $$PlanSectionsTableAnnotationComposer,
      $$PlanSectionsTableCreateCompanionBuilder,
      $$PlanSectionsTableUpdateCompanionBuilder,
      (PlanSection, $$PlanSectionsTableReferences),
      PlanSection,
      PrefetchHooks Function({bool planId, bool sectionId})
    >;
typedef $$StudentPlanSectionsTableCreateCompanionBuilder =
    StudentPlanSectionsCompanion Function({
      required String studentPlanId,
      required String sectionId,
      Value<int> rowid,
    });
typedef $$StudentPlanSectionsTableUpdateCompanionBuilder =
    StudentPlanSectionsCompanion Function({
      Value<String> studentPlanId,
      Value<String> sectionId,
      Value<int> rowid,
    });

final class $$StudentPlanSectionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $StudentPlanSectionsTable,
          StudentPlanSection
        > {
  $$StudentPlanSectionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $StudentPlansTable _studentPlanIdTable(_$AppDatabase db) => db
      .studentPlans
      .createAlias('student_plan_sections__student_plan_id__student_plans__id');

  $$StudentPlansTableProcessedTableManager get studentPlanId {
    final $_column = $_itemColumn<String>('student_plan_id')!;

    final manager = $$StudentPlansTableTableManager(
      $_db,
      $_db.studentPlans,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_studentPlanIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SectionsTable _sectionIdTable(_$AppDatabase db) => db.sections
      .createAlias('student_plan_sections__section_id__sections__id');

  $$SectionsTableProcessedTableManager get sectionId {
    final $_column = $_itemColumn<String>('section_id')!;

    final manager = $$SectionsTableTableManager(
      $_db,
      $_db.sections,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$StudentPlanSectionsTableFilterComposer
    extends Composer<_$AppDatabase, $StudentPlanSectionsTable> {
  $$StudentPlanSectionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$StudentPlansTableFilterComposer get studentPlanId {
    final $$StudentPlansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentPlanId,
      referencedTable: $db.studentPlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentPlansTableFilterComposer(
            $db: $db,
            $table: $db.studentPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SectionsTableFilterComposer get sectionId {
    final $$SectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectionId,
      referencedTable: $db.sections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectionsTableFilterComposer(
            $db: $db,
            $table: $db.sections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudentPlanSectionsTableOrderingComposer
    extends Composer<_$AppDatabase, $StudentPlanSectionsTable> {
  $$StudentPlanSectionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$StudentPlansTableOrderingComposer get studentPlanId {
    final $$StudentPlansTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentPlanId,
      referencedTable: $db.studentPlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentPlansTableOrderingComposer(
            $db: $db,
            $table: $db.studentPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SectionsTableOrderingComposer get sectionId {
    final $$SectionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectionId,
      referencedTable: $db.sections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectionsTableOrderingComposer(
            $db: $db,
            $table: $db.sections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudentPlanSectionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudentPlanSectionsTable> {
  $$StudentPlanSectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$StudentPlansTableAnnotationComposer get studentPlanId {
    final $$StudentPlansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentPlanId,
      referencedTable: $db.studentPlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentPlansTableAnnotationComposer(
            $db: $db,
            $table: $db.studentPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SectionsTableAnnotationComposer get sectionId {
    final $$SectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sectionId,
      referencedTable: $db.sections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StudentPlanSectionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StudentPlanSectionsTable,
          StudentPlanSection,
          $$StudentPlanSectionsTableFilterComposer,
          $$StudentPlanSectionsTableOrderingComposer,
          $$StudentPlanSectionsTableAnnotationComposer,
          $$StudentPlanSectionsTableCreateCompanionBuilder,
          $$StudentPlanSectionsTableUpdateCompanionBuilder,
          (StudentPlanSection, $$StudentPlanSectionsTableReferences),
          StudentPlanSection,
          PrefetchHooks Function({bool studentPlanId, bool sectionId})
        > {
  $$StudentPlanSectionsTableTableManager(
    _$AppDatabase db,
    $StudentPlanSectionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudentPlanSectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudentPlanSectionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$StudentPlanSectionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> studentPlanId = const Value.absent(),
                Value<String> sectionId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StudentPlanSectionsCompanion(
                studentPlanId: studentPlanId,
                sectionId: sectionId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String studentPlanId,
                required String sectionId,
                Value<int> rowid = const Value.absent(),
              }) => StudentPlanSectionsCompanion.insert(
                studentPlanId: studentPlanId,
                sectionId: sectionId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$StudentPlanSectionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({studentPlanId = false, sectionId = false}) {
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
                    if (studentPlanId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.studentPlanId,
                                referencedTable:
                                    $$StudentPlanSectionsTableReferences
                                        ._studentPlanIdTable(db),
                                referencedColumn:
                                    $$StudentPlanSectionsTableReferences
                                        ._studentPlanIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (sectionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sectionId,
                                referencedTable:
                                    $$StudentPlanSectionsTableReferences
                                        ._sectionIdTable(db),
                                referencedColumn:
                                    $$StudentPlanSectionsTableReferences
                                        ._sectionIdTable(db)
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

typedef $$StudentPlanSectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StudentPlanSectionsTable,
      StudentPlanSection,
      $$StudentPlanSectionsTableFilterComposer,
      $$StudentPlanSectionsTableOrderingComposer,
      $$StudentPlanSectionsTableAnnotationComposer,
      $$StudentPlanSectionsTableCreateCompanionBuilder,
      $$StudentPlanSectionsTableUpdateCompanionBuilder,
      (StudentPlanSection, $$StudentPlanSectionsTableReferences),
      StudentPlanSection,
      PrefetchHooks Function({bool studentPlanId, bool sectionId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$StudentsTableTableManager get students =>
      $$StudentsTableTableManager(_db, _db.students);
  $$StudentPlansTableTableManager get studentPlans =>
      $$StudentPlansTableTableManager(_db, _db.studentPlans);
  $$FloorsTableTableManager get floors =>
      $$FloorsTableTableManager(_db, _db.floors);
  $$SectionsTableTableManager get sections =>
      $$SectionsTableTableManager(_db, _db.sections);
  $$SeatsTableTableManager get seats =>
      $$SeatsTableTableManager(_db, _db.seats);
  $$ActiveStudentsTableTableManager get activeStudents =>
      $$ActiveStudentsTableTableManager(_db, _db.activeStudents);
  $$VisitLogsTableTableManager get visitLogs =>
      $$VisitLogsTableTableManager(_db, _db.visitLogs);
  $$PlanPurchasesTableTableManager get planPurchases =>
      $$PlanPurchasesTableTableManager(_db, _db.planPurchases);
  $$PlansTableTableManager get plans =>
      $$PlansTableTableManager(_db, _db.plans);
  $$PlanSectionsTableTableManager get planSections =>
      $$PlanSectionsTableTableManager(_db, _db.planSections);
  $$StudentPlanSectionsTableTableManager get studentPlanSections =>
      $$StudentPlanSectionsTableTableManager(_db, _db.studentPlanSections);
}
