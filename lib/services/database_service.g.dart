// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database_service.dart';

// ignore_for_file: type=lint
class $ExpenseEntriesTable extends ExpenseEntries
    with TableInfo<$ExpenseEntriesTable, ExpenseEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExpenseEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _workedPlaceMeta = const VerificationMeta(
    'workedPlace',
  );
  @override
  late final GeneratedColumn<String> workedPlace = GeneratedColumn<String>(
    'worked_place',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fromPlaceMeta = const VerificationMeta(
    'fromPlace',
  );
  @override
  late final GeneratedColumn<String> fromPlace = GeneratedColumn<String>(
    'from_place',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _toPlaceMeta = const VerificationMeta(
    'toPlace',
  );
  @override
  late final GeneratedColumn<String> toPlace = GeneratedColumn<String>(
    'to_place',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerNameMeta = const VerificationMeta(
    'customerName',
  );
  @override
  late final GeneratedColumn<String> customerName = GeneratedColumn<String>(
    'customer_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dealerDistNameMeta = const VerificationMeta(
    'dealerDistName',
  );
  @override
  late final GeneratedColumn<String> dealerDistName = GeneratedColumn<String>(
    'dealer_dist_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modeOfTravelMeta = const VerificationMeta(
    'modeOfTravel',
  );
  @override
  late final GeneratedColumn<String> modeOfTravel = GeneratedColumn<String>(
    'mode_of_travel',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _finalDistanceKmMeta = const VerificationMeta(
    'finalDistanceKm',
  );
  @override
  late final GeneratedColumn<double> finalDistanceKm = GeneratedColumn<double>(
    'final_distance_km',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trainBusMeta = const VerificationMeta(
    'trainBus',
  );
  @override
  late final GeneratedColumn<double> trainBus = GeneratedColumn<double>(
    'train_bus',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _autoCabMeta = const VerificationMeta(
    'autoCab',
  );
  @override
  late final GeneratedColumn<double> autoCab = GeneratedColumn<double>(
    'auto_cab',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hotelBillMeta = const VerificationMeta(
    'hotelBill',
  );
  @override
  late final GeneratedColumn<double> hotelBill = GeneratedColumn<double>(
    'hotel_bill',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _foodExpenseMeta = const VerificationMeta(
    'foodExpense',
  );
  @override
  late final GeneratedColumn<double> foodExpense = GeneratedColumn<double>(
    'food_expense',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _miscExpensesMeta = const VerificationMeta(
    'miscExpenses',
  );
  @override
  late final GeneratedColumn<double> miscExpenses = GeneratedColumn<double>(
    'misc_expenses',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _comptMeta = const VerificationMeta('compt');
  @override
  late final GeneratedColumn<String> compt = GeneratedColumn<String>(
    'compt',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _machineSlNoMeta = const VerificationMeta(
    'machineSlNo',
  );
  @override
  late final GeneratedColumn<String> machineSlNo = GeneratedColumn<String>(
    'machine_sl_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _remarksMeta = const VerificationMeta(
    'remarks',
  );
  @override
  late final GeneratedColumn<String> remarks = GeneratedColumn<String>(
    'remarks',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _monthMeta = const VerificationMeta('month');
  @override
  late final GeneratedColumn<int> month = GeneratedColumn<int>(
    'month',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attachmentsMeta = const VerificationMeta(
    'attachments',
  );
  @override
  late final GeneratedColumn<String> attachments = GeneratedColumn<String>(
    'attachments',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    date,
    workedPlace,
    fromPlace,
    toPlace,
    customerName,
    dealerDistName,
    modeOfTravel,
    finalDistanceKm,
    trainBus,
    autoCab,
    hotelBill,
    foodExpense,
    miscExpenses,
    compt,
    machineSlNo,
    amount,
    remarks,
    month,
    year,
    attachments,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'expense_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExpenseEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('worked_place')) {
      context.handle(
        _workedPlaceMeta,
        workedPlace.isAcceptableOrUnknown(
          data['worked_place']!,
          _workedPlaceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_workedPlaceMeta);
    }
    if (data.containsKey('from_place')) {
      context.handle(
        _fromPlaceMeta,
        fromPlace.isAcceptableOrUnknown(data['from_place']!, _fromPlaceMeta),
      );
    } else if (isInserting) {
      context.missing(_fromPlaceMeta);
    }
    if (data.containsKey('to_place')) {
      context.handle(
        _toPlaceMeta,
        toPlace.isAcceptableOrUnknown(data['to_place']!, _toPlaceMeta),
      );
    } else if (isInserting) {
      context.missing(_toPlaceMeta);
    }
    if (data.containsKey('customer_name')) {
      context.handle(
        _customerNameMeta,
        customerName.isAcceptableOrUnknown(
          data['customer_name']!,
          _customerNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_customerNameMeta);
    }
    if (data.containsKey('dealer_dist_name')) {
      context.handle(
        _dealerDistNameMeta,
        dealerDistName.isAcceptableOrUnknown(
          data['dealer_dist_name']!,
          _dealerDistNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dealerDistNameMeta);
    }
    if (data.containsKey('mode_of_travel')) {
      context.handle(
        _modeOfTravelMeta,
        modeOfTravel.isAcceptableOrUnknown(
          data['mode_of_travel']!,
          _modeOfTravelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_modeOfTravelMeta);
    }
    if (data.containsKey('final_distance_km')) {
      context.handle(
        _finalDistanceKmMeta,
        finalDistanceKm.isAcceptableOrUnknown(
          data['final_distance_km']!,
          _finalDistanceKmMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_finalDistanceKmMeta);
    }
    if (data.containsKey('train_bus')) {
      context.handle(
        _trainBusMeta,
        trainBus.isAcceptableOrUnknown(data['train_bus']!, _trainBusMeta),
      );
    }
    if (data.containsKey('auto_cab')) {
      context.handle(
        _autoCabMeta,
        autoCab.isAcceptableOrUnknown(data['auto_cab']!, _autoCabMeta),
      );
    }
    if (data.containsKey('hotel_bill')) {
      context.handle(
        _hotelBillMeta,
        hotelBill.isAcceptableOrUnknown(data['hotel_bill']!, _hotelBillMeta),
      );
    }
    if (data.containsKey('food_expense')) {
      context.handle(
        _foodExpenseMeta,
        foodExpense.isAcceptableOrUnknown(
          data['food_expense']!,
          _foodExpenseMeta,
        ),
      );
    }
    if (data.containsKey('misc_expenses')) {
      context.handle(
        _miscExpensesMeta,
        miscExpenses.isAcceptableOrUnknown(
          data['misc_expenses']!,
          _miscExpensesMeta,
        ),
      );
    }
    if (data.containsKey('compt')) {
      context.handle(
        _comptMeta,
        compt.isAcceptableOrUnknown(data['compt']!, _comptMeta),
      );
    }
    if (data.containsKey('machine_sl_no')) {
      context.handle(
        _machineSlNoMeta,
        machineSlNo.isAcceptableOrUnknown(
          data['machine_sl_no']!,
          _machineSlNoMeta,
        ),
      );
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('remarks')) {
      context.handle(
        _remarksMeta,
        remarks.isAcceptableOrUnknown(data['remarks']!, _remarksMeta),
      );
    }
    if (data.containsKey('month')) {
      context.handle(
        _monthMeta,
        month.isAcceptableOrUnknown(data['month']!, _monthMeta),
      );
    } else if (isInserting) {
      context.missing(_monthMeta);
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    } else if (isInserting) {
      context.missing(_yearMeta);
    }
    if (data.containsKey('attachments')) {
      context.handle(
        _attachmentsMeta,
        attachments.isAcceptableOrUnknown(
          data['attachments']!,
          _attachmentsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExpenseEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExpenseEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      workedPlace: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}worked_place'],
      )!,
      fromPlace: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}from_place'],
      )!,
      toPlace: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}to_place'],
      )!,
      customerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_name'],
      )!,
      dealerDistName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dealer_dist_name'],
      )!,
      modeOfTravel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode_of_travel'],
      )!,
      finalDistanceKm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}final_distance_km'],
      )!,
      trainBus: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}train_bus'],
      ),
      autoCab: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}auto_cab'],
      ),
      hotelBill: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}hotel_bill'],
      ),
      foodExpense: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}food_expense'],
      ),
      miscExpenses: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}misc_expenses'],
      ),
      compt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}compt'],
      ),
      machineSlNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}machine_sl_no'],
      ),
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      remarks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remarks'],
      ),
      month: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}month'],
      )!,
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      )!,
      attachments: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attachments'],
      ),
    );
  }

  @override
  $ExpenseEntriesTable createAlias(String alias) {
    return $ExpenseEntriesTable(attachedDatabase, alias);
  }
}

class ExpenseEntry extends DataClass implements Insertable<ExpenseEntry> {
  final String id;
  final DateTime date;
  final String workedPlace;
  final String fromPlace;
  final String toPlace;
  final String customerName;
  final String dealerDistName;
  final String modeOfTravel;
  final double finalDistanceKm;
  final double? trainBus;
  final double? autoCab;
  final double? hotelBill;
  final double? foodExpense;
  final double? miscExpenses;
  final String? compt;
  final String? machineSlNo;
  final double amount;
  final String? remarks;
  final int month;
  final int year;
  final String? attachments;
  const ExpenseEntry({
    required this.id,
    required this.date,
    required this.workedPlace,
    required this.fromPlace,
    required this.toPlace,
    required this.customerName,
    required this.dealerDistName,
    required this.modeOfTravel,
    required this.finalDistanceKm,
    this.trainBus,
    this.autoCab,
    this.hotelBill,
    this.foodExpense,
    this.miscExpenses,
    this.compt,
    this.machineSlNo,
    required this.amount,
    this.remarks,
    required this.month,
    required this.year,
    this.attachments,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['date'] = Variable<DateTime>(date);
    map['worked_place'] = Variable<String>(workedPlace);
    map['from_place'] = Variable<String>(fromPlace);
    map['to_place'] = Variable<String>(toPlace);
    map['customer_name'] = Variable<String>(customerName);
    map['dealer_dist_name'] = Variable<String>(dealerDistName);
    map['mode_of_travel'] = Variable<String>(modeOfTravel);
    map['final_distance_km'] = Variable<double>(finalDistanceKm);
    if (!nullToAbsent || trainBus != null) {
      map['train_bus'] = Variable<double>(trainBus);
    }
    if (!nullToAbsent || autoCab != null) {
      map['auto_cab'] = Variable<double>(autoCab);
    }
    if (!nullToAbsent || hotelBill != null) {
      map['hotel_bill'] = Variable<double>(hotelBill);
    }
    if (!nullToAbsent || foodExpense != null) {
      map['food_expense'] = Variable<double>(foodExpense);
    }
    if (!nullToAbsent || miscExpenses != null) {
      map['misc_expenses'] = Variable<double>(miscExpenses);
    }
    if (!nullToAbsent || compt != null) {
      map['compt'] = Variable<String>(compt);
    }
    if (!nullToAbsent || machineSlNo != null) {
      map['machine_sl_no'] = Variable<String>(machineSlNo);
    }
    map['amount'] = Variable<double>(amount);
    if (!nullToAbsent || remarks != null) {
      map['remarks'] = Variable<String>(remarks);
    }
    map['month'] = Variable<int>(month);
    map['year'] = Variable<int>(year);
    if (!nullToAbsent || attachments != null) {
      map['attachments'] = Variable<String>(attachments);
    }
    return map;
  }

  ExpenseEntriesCompanion toCompanion(bool nullToAbsent) {
    return ExpenseEntriesCompanion(
      id: Value(id),
      date: Value(date),
      workedPlace: Value(workedPlace),
      fromPlace: Value(fromPlace),
      toPlace: Value(toPlace),
      customerName: Value(customerName),
      dealerDistName: Value(dealerDistName),
      modeOfTravel: Value(modeOfTravel),
      finalDistanceKm: Value(finalDistanceKm),
      trainBus: trainBus == null && nullToAbsent
          ? const Value.absent()
          : Value(trainBus),
      autoCab: autoCab == null && nullToAbsent
          ? const Value.absent()
          : Value(autoCab),
      hotelBill: hotelBill == null && nullToAbsent
          ? const Value.absent()
          : Value(hotelBill),
      foodExpense: foodExpense == null && nullToAbsent
          ? const Value.absent()
          : Value(foodExpense),
      miscExpenses: miscExpenses == null && nullToAbsent
          ? const Value.absent()
          : Value(miscExpenses),
      compt: compt == null && nullToAbsent
          ? const Value.absent()
          : Value(compt),
      machineSlNo: machineSlNo == null && nullToAbsent
          ? const Value.absent()
          : Value(machineSlNo),
      amount: Value(amount),
      remarks: remarks == null && nullToAbsent
          ? const Value.absent()
          : Value(remarks),
      month: Value(month),
      year: Value(year),
      attachments: attachments == null && nullToAbsent
          ? const Value.absent()
          : Value(attachments),
    );
  }

  factory ExpenseEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExpenseEntry(
      id: serializer.fromJson<String>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      workedPlace: serializer.fromJson<String>(json['workedPlace']),
      fromPlace: serializer.fromJson<String>(json['fromPlace']),
      toPlace: serializer.fromJson<String>(json['toPlace']),
      customerName: serializer.fromJson<String>(json['customerName']),
      dealerDistName: serializer.fromJson<String>(json['dealerDistName']),
      modeOfTravel: serializer.fromJson<String>(json['modeOfTravel']),
      finalDistanceKm: serializer.fromJson<double>(json['finalDistanceKm']),
      trainBus: serializer.fromJson<double?>(json['trainBus']),
      autoCab: serializer.fromJson<double?>(json['autoCab']),
      hotelBill: serializer.fromJson<double?>(json['hotelBill']),
      foodExpense: serializer.fromJson<double?>(json['foodExpense']),
      miscExpenses: serializer.fromJson<double?>(json['miscExpenses']),
      compt: serializer.fromJson<String?>(json['compt']),
      machineSlNo: serializer.fromJson<String?>(json['machineSlNo']),
      amount: serializer.fromJson<double>(json['amount']),
      remarks: serializer.fromJson<String?>(json['remarks']),
      month: serializer.fromJson<int>(json['month']),
      year: serializer.fromJson<int>(json['year']),
      attachments: serializer.fromJson<String?>(json['attachments']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'date': serializer.toJson<DateTime>(date),
      'workedPlace': serializer.toJson<String>(workedPlace),
      'fromPlace': serializer.toJson<String>(fromPlace),
      'toPlace': serializer.toJson<String>(toPlace),
      'customerName': serializer.toJson<String>(customerName),
      'dealerDistName': serializer.toJson<String>(dealerDistName),
      'modeOfTravel': serializer.toJson<String>(modeOfTravel),
      'finalDistanceKm': serializer.toJson<double>(finalDistanceKm),
      'trainBus': serializer.toJson<double?>(trainBus),
      'autoCab': serializer.toJson<double?>(autoCab),
      'hotelBill': serializer.toJson<double?>(hotelBill),
      'foodExpense': serializer.toJson<double?>(foodExpense),
      'miscExpenses': serializer.toJson<double?>(miscExpenses),
      'compt': serializer.toJson<String?>(compt),
      'machineSlNo': serializer.toJson<String?>(machineSlNo),
      'amount': serializer.toJson<double>(amount),
      'remarks': serializer.toJson<String?>(remarks),
      'month': serializer.toJson<int>(month),
      'year': serializer.toJson<int>(year),
      'attachments': serializer.toJson<String?>(attachments),
    };
  }

  ExpenseEntry copyWith({
    String? id,
    DateTime? date,
    String? workedPlace,
    String? fromPlace,
    String? toPlace,
    String? customerName,
    String? dealerDistName,
    String? modeOfTravel,
    double? finalDistanceKm,
    Value<double?> trainBus = const Value.absent(),
    Value<double?> autoCab = const Value.absent(),
    Value<double?> hotelBill = const Value.absent(),
    Value<double?> foodExpense = const Value.absent(),
    Value<double?> miscExpenses = const Value.absent(),
    Value<String?> compt = const Value.absent(),
    Value<String?> machineSlNo = const Value.absent(),
    double? amount,
    Value<String?> remarks = const Value.absent(),
    int? month,
    int? year,
    Value<String?> attachments = const Value.absent(),
  }) => ExpenseEntry(
    id: id ?? this.id,
    date: date ?? this.date,
    workedPlace: workedPlace ?? this.workedPlace,
    fromPlace: fromPlace ?? this.fromPlace,
    toPlace: toPlace ?? this.toPlace,
    customerName: customerName ?? this.customerName,
    dealerDistName: dealerDistName ?? this.dealerDistName,
    modeOfTravel: modeOfTravel ?? this.modeOfTravel,
    finalDistanceKm: finalDistanceKm ?? this.finalDistanceKm,
    trainBus: trainBus.present ? trainBus.value : this.trainBus,
    autoCab: autoCab.present ? autoCab.value : this.autoCab,
    hotelBill: hotelBill.present ? hotelBill.value : this.hotelBill,
    foodExpense: foodExpense.present ? foodExpense.value : this.foodExpense,
    miscExpenses: miscExpenses.present ? miscExpenses.value : this.miscExpenses,
    compt: compt.present ? compt.value : this.compt,
    machineSlNo: machineSlNo.present ? machineSlNo.value : this.machineSlNo,
    amount: amount ?? this.amount,
    remarks: remarks.present ? remarks.value : this.remarks,
    month: month ?? this.month,
    year: year ?? this.year,
    attachments: attachments.present ? attachments.value : this.attachments,
  );
  ExpenseEntry copyWithCompanion(ExpenseEntriesCompanion data) {
    return ExpenseEntry(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      workedPlace: data.workedPlace.present
          ? data.workedPlace.value
          : this.workedPlace,
      fromPlace: data.fromPlace.present ? data.fromPlace.value : this.fromPlace,
      toPlace: data.toPlace.present ? data.toPlace.value : this.toPlace,
      customerName: data.customerName.present
          ? data.customerName.value
          : this.customerName,
      dealerDistName: data.dealerDistName.present
          ? data.dealerDistName.value
          : this.dealerDistName,
      modeOfTravel: data.modeOfTravel.present
          ? data.modeOfTravel.value
          : this.modeOfTravel,
      finalDistanceKm: data.finalDistanceKm.present
          ? data.finalDistanceKm.value
          : this.finalDistanceKm,
      trainBus: data.trainBus.present ? data.trainBus.value : this.trainBus,
      autoCab: data.autoCab.present ? data.autoCab.value : this.autoCab,
      hotelBill: data.hotelBill.present ? data.hotelBill.value : this.hotelBill,
      foodExpense: data.foodExpense.present
          ? data.foodExpense.value
          : this.foodExpense,
      miscExpenses: data.miscExpenses.present
          ? data.miscExpenses.value
          : this.miscExpenses,
      compt: data.compt.present ? data.compt.value : this.compt,
      machineSlNo: data.machineSlNo.present
          ? data.machineSlNo.value
          : this.machineSlNo,
      amount: data.amount.present ? data.amount.value : this.amount,
      remarks: data.remarks.present ? data.remarks.value : this.remarks,
      month: data.month.present ? data.month.value : this.month,
      year: data.year.present ? data.year.value : this.year,
      attachments: data.attachments.present
          ? data.attachments.value
          : this.attachments,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExpenseEntry(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('workedPlace: $workedPlace, ')
          ..write('fromPlace: $fromPlace, ')
          ..write('toPlace: $toPlace, ')
          ..write('customerName: $customerName, ')
          ..write('dealerDistName: $dealerDistName, ')
          ..write('modeOfTravel: $modeOfTravel, ')
          ..write('finalDistanceKm: $finalDistanceKm, ')
          ..write('trainBus: $trainBus, ')
          ..write('autoCab: $autoCab, ')
          ..write('hotelBill: $hotelBill, ')
          ..write('foodExpense: $foodExpense, ')
          ..write('miscExpenses: $miscExpenses, ')
          ..write('compt: $compt, ')
          ..write('machineSlNo: $machineSlNo, ')
          ..write('amount: $amount, ')
          ..write('remarks: $remarks, ')
          ..write('month: $month, ')
          ..write('year: $year, ')
          ..write('attachments: $attachments')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    date,
    workedPlace,
    fromPlace,
    toPlace,
    customerName,
    dealerDistName,
    modeOfTravel,
    finalDistanceKm,
    trainBus,
    autoCab,
    hotelBill,
    foodExpense,
    miscExpenses,
    compt,
    machineSlNo,
    amount,
    remarks,
    month,
    year,
    attachments,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExpenseEntry &&
          other.id == this.id &&
          other.date == this.date &&
          other.workedPlace == this.workedPlace &&
          other.fromPlace == this.fromPlace &&
          other.toPlace == this.toPlace &&
          other.customerName == this.customerName &&
          other.dealerDistName == this.dealerDistName &&
          other.modeOfTravel == this.modeOfTravel &&
          other.finalDistanceKm == this.finalDistanceKm &&
          other.trainBus == this.trainBus &&
          other.autoCab == this.autoCab &&
          other.hotelBill == this.hotelBill &&
          other.foodExpense == this.foodExpense &&
          other.miscExpenses == this.miscExpenses &&
          other.compt == this.compt &&
          other.machineSlNo == this.machineSlNo &&
          other.amount == this.amount &&
          other.remarks == this.remarks &&
          other.month == this.month &&
          other.year == this.year &&
          other.attachments == this.attachments);
}

class ExpenseEntriesCompanion extends UpdateCompanion<ExpenseEntry> {
  final Value<String> id;
  final Value<DateTime> date;
  final Value<String> workedPlace;
  final Value<String> fromPlace;
  final Value<String> toPlace;
  final Value<String> customerName;
  final Value<String> dealerDistName;
  final Value<String> modeOfTravel;
  final Value<double> finalDistanceKm;
  final Value<double?> trainBus;
  final Value<double?> autoCab;
  final Value<double?> hotelBill;
  final Value<double?> foodExpense;
  final Value<double?> miscExpenses;
  final Value<String?> compt;
  final Value<String?> machineSlNo;
  final Value<double> amount;
  final Value<String?> remarks;
  final Value<int> month;
  final Value<int> year;
  final Value<String?> attachments;
  final Value<int> rowid;
  const ExpenseEntriesCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.workedPlace = const Value.absent(),
    this.fromPlace = const Value.absent(),
    this.toPlace = const Value.absent(),
    this.customerName = const Value.absent(),
    this.dealerDistName = const Value.absent(),
    this.modeOfTravel = const Value.absent(),
    this.finalDistanceKm = const Value.absent(),
    this.trainBus = const Value.absent(),
    this.autoCab = const Value.absent(),
    this.hotelBill = const Value.absent(),
    this.foodExpense = const Value.absent(),
    this.miscExpenses = const Value.absent(),
    this.compt = const Value.absent(),
    this.machineSlNo = const Value.absent(),
    this.amount = const Value.absent(),
    this.remarks = const Value.absent(),
    this.month = const Value.absent(),
    this.year = const Value.absent(),
    this.attachments = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExpenseEntriesCompanion.insert({
    required String id,
    required DateTime date,
    required String workedPlace,
    required String fromPlace,
    required String toPlace,
    required String customerName,
    required String dealerDistName,
    required String modeOfTravel,
    required double finalDistanceKm,
    this.trainBus = const Value.absent(),
    this.autoCab = const Value.absent(),
    this.hotelBill = const Value.absent(),
    this.foodExpense = const Value.absent(),
    this.miscExpenses = const Value.absent(),
    this.compt = const Value.absent(),
    this.machineSlNo = const Value.absent(),
    required double amount,
    this.remarks = const Value.absent(),
    required int month,
    required int year,
    this.attachments = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       date = Value(date),
       workedPlace = Value(workedPlace),
       fromPlace = Value(fromPlace),
       toPlace = Value(toPlace),
       customerName = Value(customerName),
       dealerDistName = Value(dealerDistName),
       modeOfTravel = Value(modeOfTravel),
       finalDistanceKm = Value(finalDistanceKm),
       amount = Value(amount),
       month = Value(month),
       year = Value(year);
  static Insertable<ExpenseEntry> custom({
    Expression<String>? id,
    Expression<DateTime>? date,
    Expression<String>? workedPlace,
    Expression<String>? fromPlace,
    Expression<String>? toPlace,
    Expression<String>? customerName,
    Expression<String>? dealerDistName,
    Expression<String>? modeOfTravel,
    Expression<double>? finalDistanceKm,
    Expression<double>? trainBus,
    Expression<double>? autoCab,
    Expression<double>? hotelBill,
    Expression<double>? foodExpense,
    Expression<double>? miscExpenses,
    Expression<String>? compt,
    Expression<String>? machineSlNo,
    Expression<double>? amount,
    Expression<String>? remarks,
    Expression<int>? month,
    Expression<int>? year,
    Expression<String>? attachments,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (workedPlace != null) 'worked_place': workedPlace,
      if (fromPlace != null) 'from_place': fromPlace,
      if (toPlace != null) 'to_place': toPlace,
      if (customerName != null) 'customer_name': customerName,
      if (dealerDistName != null) 'dealer_dist_name': dealerDistName,
      if (modeOfTravel != null) 'mode_of_travel': modeOfTravel,
      if (finalDistanceKm != null) 'final_distance_km': finalDistanceKm,
      if (trainBus != null) 'train_bus': trainBus,
      if (autoCab != null) 'auto_cab': autoCab,
      if (hotelBill != null) 'hotel_bill': hotelBill,
      if (foodExpense != null) 'food_expense': foodExpense,
      if (miscExpenses != null) 'misc_expenses': miscExpenses,
      if (compt != null) 'compt': compt,
      if (machineSlNo != null) 'machine_sl_no': machineSlNo,
      if (amount != null) 'amount': amount,
      if (remarks != null) 'remarks': remarks,
      if (month != null) 'month': month,
      if (year != null) 'year': year,
      if (attachments != null) 'attachments': attachments,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExpenseEntriesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? date,
    Value<String>? workedPlace,
    Value<String>? fromPlace,
    Value<String>? toPlace,
    Value<String>? customerName,
    Value<String>? dealerDistName,
    Value<String>? modeOfTravel,
    Value<double>? finalDistanceKm,
    Value<double?>? trainBus,
    Value<double?>? autoCab,
    Value<double?>? hotelBill,
    Value<double?>? foodExpense,
    Value<double?>? miscExpenses,
    Value<String?>? compt,
    Value<String?>? machineSlNo,
    Value<double>? amount,
    Value<String?>? remarks,
    Value<int>? month,
    Value<int>? year,
    Value<String?>? attachments,
    Value<int>? rowid,
  }) {
    return ExpenseEntriesCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      workedPlace: workedPlace ?? this.workedPlace,
      fromPlace: fromPlace ?? this.fromPlace,
      toPlace: toPlace ?? this.toPlace,
      customerName: customerName ?? this.customerName,
      dealerDistName: dealerDistName ?? this.dealerDistName,
      modeOfTravel: modeOfTravel ?? this.modeOfTravel,
      finalDistanceKm: finalDistanceKm ?? this.finalDistanceKm,
      trainBus: trainBus ?? this.trainBus,
      autoCab: autoCab ?? this.autoCab,
      hotelBill: hotelBill ?? this.hotelBill,
      foodExpense: foodExpense ?? this.foodExpense,
      miscExpenses: miscExpenses ?? this.miscExpenses,
      compt: compt ?? this.compt,
      machineSlNo: machineSlNo ?? this.machineSlNo,
      amount: amount ?? this.amount,
      remarks: remarks ?? this.remarks,
      month: month ?? this.month,
      year: year ?? this.year,
      attachments: attachments ?? this.attachments,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (workedPlace.present) {
      map['worked_place'] = Variable<String>(workedPlace.value);
    }
    if (fromPlace.present) {
      map['from_place'] = Variable<String>(fromPlace.value);
    }
    if (toPlace.present) {
      map['to_place'] = Variable<String>(toPlace.value);
    }
    if (customerName.present) {
      map['customer_name'] = Variable<String>(customerName.value);
    }
    if (dealerDistName.present) {
      map['dealer_dist_name'] = Variable<String>(dealerDistName.value);
    }
    if (modeOfTravel.present) {
      map['mode_of_travel'] = Variable<String>(modeOfTravel.value);
    }
    if (finalDistanceKm.present) {
      map['final_distance_km'] = Variable<double>(finalDistanceKm.value);
    }
    if (trainBus.present) {
      map['train_bus'] = Variable<double>(trainBus.value);
    }
    if (autoCab.present) {
      map['auto_cab'] = Variable<double>(autoCab.value);
    }
    if (hotelBill.present) {
      map['hotel_bill'] = Variable<double>(hotelBill.value);
    }
    if (foodExpense.present) {
      map['food_expense'] = Variable<double>(foodExpense.value);
    }
    if (miscExpenses.present) {
      map['misc_expenses'] = Variable<double>(miscExpenses.value);
    }
    if (compt.present) {
      map['compt'] = Variable<String>(compt.value);
    }
    if (machineSlNo.present) {
      map['machine_sl_no'] = Variable<String>(machineSlNo.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (remarks.present) {
      map['remarks'] = Variable<String>(remarks.value);
    }
    if (month.present) {
      map['month'] = Variable<int>(month.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (attachments.present) {
      map['attachments'] = Variable<String>(attachments.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExpenseEntriesCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('workedPlace: $workedPlace, ')
          ..write('fromPlace: $fromPlace, ')
          ..write('toPlace: $toPlace, ')
          ..write('customerName: $customerName, ')
          ..write('dealerDistName: $dealerDistName, ')
          ..write('modeOfTravel: $modeOfTravel, ')
          ..write('finalDistanceKm: $finalDistanceKm, ')
          ..write('trainBus: $trainBus, ')
          ..write('autoCab: $autoCab, ')
          ..write('hotelBill: $hotelBill, ')
          ..write('foodExpense: $foodExpense, ')
          ..write('miscExpenses: $miscExpenses, ')
          ..write('compt: $compt, ')
          ..write('machineSlNo: $machineSlNo, ')
          ..write('amount: $amount, ')
          ..write('remarks: $remarks, ')
          ..write('month: $month, ')
          ..write('year: $year, ')
          ..write('attachments: $attachments, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ComplaintEntriesTable extends ComplaintEntries
    with TableInfo<$ComplaintEntriesTable, ComplaintEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ComplaintEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slNoMeta = const VerificationMeta('slNo');
  @override
  late final GeneratedColumn<int> slNo = GeneratedColumn<int>(
    'sl_no',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _complaintReceivedDateMeta =
      const VerificationMeta('complaintReceivedDate');
  @override
  late final GeneratedColumn<DateTime> complaintReceivedDate =
      GeneratedColumn<DateTime>(
        'complaint_received_date',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _complaintNoMeta = const VerificationMeta(
    'complaintNo',
  );
  @override
  late final GeneratedColumn<String> complaintNo = GeneratedColumn<String>(
    'complaint_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attendedByMeta = const VerificationMeta(
    'attendedBy',
  );
  @override
  late final GeneratedColumn<String> attendedBy = GeneratedColumn<String>(
    'attended_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _productCodeMeta = const VerificationMeta(
    'productCode',
  );
  @override
  late final GeneratedColumn<String> productCode = GeneratedColumn<String>(
    'product_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chineseSLNoMeta = const VerificationMeta(
    'chineseSLNo',
  );
  @override
  late final GeneratedColumn<String> chineseSLNo = GeneratedColumn<String>(
    'chinese_s_l_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _warrantyDetailsMeta = const VerificationMeta(
    'warrantyDetails',
  );
  @override
  late final GeneratedColumn<String> warrantyDetails = GeneratedColumn<String>(
    'warranty_details',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _repeatedComplaintMeta = const VerificationMeta(
    'repeatedComplaint',
  );
  @override
  late final GeneratedColumn<bool> repeatedComplaint = GeneratedColumn<bool>(
    'repeated_complaint',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("repeated_complaint" IN (0, 1))',
    ),
  );
  static const VerificationMeta _noOfTimesMeta = const VerificationMeta(
    'noOfTimes',
  );
  @override
  late final GeneratedColumn<int> noOfTimes = GeneratedColumn<int>(
    'no_of_times',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dealerNameMeta = const VerificationMeta(
    'dealerName',
  );
  @override
  late final GeneratedColumn<String> dealerName = GeneratedColumn<String>(
    'dealer_name',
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _locationMeta = const VerificationMeta(
    'location',
  );
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
    'location',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _problemObservedMeta = const VerificationMeta(
    'problemObserved',
  );
  @override
  late final GeneratedColumn<String> problemObserved = GeneratedColumn<String>(
    'problem_observed',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _partsReplacedMeta = const VerificationMeta(
    'partsReplaced',
  );
  @override
  late final GeneratedColumn<String> partsReplaced = GeneratedColumn<String>(
    'parts_replaced',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remarksMeta = const VerificationMeta(
    'remarks',
  );
  @override
  late final GeneratedColumn<String> remarks = GeneratedColumn<String>(
    'remarks',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serviceCostSpentMeta = const VerificationMeta(
    'serviceCostSpent',
  );
  @override
  late final GeneratedColumn<double> serviceCostSpent = GeneratedColumn<double>(
    'service_cost_spent',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serviceChargeReceivedMeta =
      const VerificationMeta('serviceChargeReceived');
  @override
  late final GeneratedColumn<double> serviceChargeReceived =
      GeneratedColumn<double>(
        'service_charge_received',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _invDateMeta = const VerificationMeta(
    'invDate',
  );
  @override
  late final GeneratedColumn<DateTime> invDate = GeneratedColumn<DateTime>(
    'inv_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _receiptNoInvNoMeta = const VerificationMeta(
    'receiptNoInvNo',
  );
  @override
  late final GeneratedColumn<String> receiptNoInvNo = GeneratedColumn<String>(
    'receipt_no_inv_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalMachineRunHoursMeta =
      const VerificationMeta('totalMachineRunHours');
  @override
  late final GeneratedColumn<double> totalMachineRunHours =
      GeneratedColumn<double>(
        'total_machine_run_hours',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _complaintSolvedDateMeta =
      const VerificationMeta('complaintSolvedDate');
  @override
  late final GeneratedColumn<DateTime> complaintSolvedDate =
      GeneratedColumn<DateTime>(
        'complaint_solved_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _complaintReceivedTimeMeta =
      const VerificationMeta('complaintReceivedTime');
  @override
  late final GeneratedColumn<String> complaintReceivedTime =
      GeneratedColumn<String>(
        'complaint_received_time',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _complaintSolvedTimeMeta =
      const VerificationMeta('complaintSolvedTime');
  @override
  late final GeneratedColumn<String> complaintSolvedTime =
      GeneratedColumn<String>(
        'complaint_solved_time',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _customerMobileMeta = const VerificationMeta(
    'customerMobile',
  );
  @override
  late final GeneratedColumn<String> customerMobile = GeneratedColumn<String>(
    'customer_mobile',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _monthMeta = const VerificationMeta('month');
  @override
  late final GeneratedColumn<int> month = GeneratedColumn<int>(
    'month',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    slNo,
    complaintReceivedDate,
    complaintNo,
    attendedBy,
    productCode,
    chineseSLNo,
    warrantyDetails,
    repeatedComplaint,
    noOfTimes,
    dealerName,
    state,
    location,
    problemObserved,
    partsReplaced,
    remarks,
    serviceCostSpent,
    serviceChargeReceived,
    invDate,
    receiptNoInvNo,
    totalMachineRunHours,
    complaintSolvedDate,
    complaintReceivedTime,
    complaintSolvedTime,
    customerMobile,
    month,
    year,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'complaint_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ComplaintEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sl_no')) {
      context.handle(
        _slNoMeta,
        slNo.isAcceptableOrUnknown(data['sl_no']!, _slNoMeta),
      );
    }
    if (data.containsKey('complaint_received_date')) {
      context.handle(
        _complaintReceivedDateMeta,
        complaintReceivedDate.isAcceptableOrUnknown(
          data['complaint_received_date']!,
          _complaintReceivedDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_complaintReceivedDateMeta);
    }
    if (data.containsKey('complaint_no')) {
      context.handle(
        _complaintNoMeta,
        complaintNo.isAcceptableOrUnknown(
          data['complaint_no']!,
          _complaintNoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_complaintNoMeta);
    }
    if (data.containsKey('attended_by')) {
      context.handle(
        _attendedByMeta,
        attendedBy.isAcceptableOrUnknown(data['attended_by']!, _attendedByMeta),
      );
    } else if (isInserting) {
      context.missing(_attendedByMeta);
    }
    if (data.containsKey('product_code')) {
      context.handle(
        _productCodeMeta,
        productCode.isAcceptableOrUnknown(
          data['product_code']!,
          _productCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_productCodeMeta);
    }
    if (data.containsKey('chinese_s_l_no')) {
      context.handle(
        _chineseSLNoMeta,
        chineseSLNo.isAcceptableOrUnknown(
          data['chinese_s_l_no']!,
          _chineseSLNoMeta,
        ),
      );
    }
    if (data.containsKey('warranty_details')) {
      context.handle(
        _warrantyDetailsMeta,
        warrantyDetails.isAcceptableOrUnknown(
          data['warranty_details']!,
          _warrantyDetailsMeta,
        ),
      );
    }
    if (data.containsKey('repeated_complaint')) {
      context.handle(
        _repeatedComplaintMeta,
        repeatedComplaint.isAcceptableOrUnknown(
          data['repeated_complaint']!,
          _repeatedComplaintMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_repeatedComplaintMeta);
    }
    if (data.containsKey('no_of_times')) {
      context.handle(
        _noOfTimesMeta,
        noOfTimes.isAcceptableOrUnknown(data['no_of_times']!, _noOfTimesMeta),
      );
    }
    if (data.containsKey('dealer_name')) {
      context.handle(
        _dealerNameMeta,
        dealerName.isAcceptableOrUnknown(data['dealer_name']!, _dealerNameMeta),
      );
    } else if (isInserting) {
      context.missing(_dealerNameMeta);
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    } else if (isInserting) {
      context.missing(_stateMeta);
    }
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    } else if (isInserting) {
      context.missing(_locationMeta);
    }
    if (data.containsKey('problem_observed')) {
      context.handle(
        _problemObservedMeta,
        problemObserved.isAcceptableOrUnknown(
          data['problem_observed']!,
          _problemObservedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_problemObservedMeta);
    }
    if (data.containsKey('parts_replaced')) {
      context.handle(
        _partsReplacedMeta,
        partsReplaced.isAcceptableOrUnknown(
          data['parts_replaced']!,
          _partsReplacedMeta,
        ),
      );
    }
    if (data.containsKey('remarks')) {
      context.handle(
        _remarksMeta,
        remarks.isAcceptableOrUnknown(data['remarks']!, _remarksMeta),
      );
    }
    if (data.containsKey('service_cost_spent')) {
      context.handle(
        _serviceCostSpentMeta,
        serviceCostSpent.isAcceptableOrUnknown(
          data['service_cost_spent']!,
          _serviceCostSpentMeta,
        ),
      );
    }
    if (data.containsKey('service_charge_received')) {
      context.handle(
        _serviceChargeReceivedMeta,
        serviceChargeReceived.isAcceptableOrUnknown(
          data['service_charge_received']!,
          _serviceChargeReceivedMeta,
        ),
      );
    }
    if (data.containsKey('inv_date')) {
      context.handle(
        _invDateMeta,
        invDate.isAcceptableOrUnknown(data['inv_date']!, _invDateMeta),
      );
    }
    if (data.containsKey('receipt_no_inv_no')) {
      context.handle(
        _receiptNoInvNoMeta,
        receiptNoInvNo.isAcceptableOrUnknown(
          data['receipt_no_inv_no']!,
          _receiptNoInvNoMeta,
        ),
      );
    }
    if (data.containsKey('total_machine_run_hours')) {
      context.handle(
        _totalMachineRunHoursMeta,
        totalMachineRunHours.isAcceptableOrUnknown(
          data['total_machine_run_hours']!,
          _totalMachineRunHoursMeta,
        ),
      );
    }
    if (data.containsKey('complaint_solved_date')) {
      context.handle(
        _complaintSolvedDateMeta,
        complaintSolvedDate.isAcceptableOrUnknown(
          data['complaint_solved_date']!,
          _complaintSolvedDateMeta,
        ),
      );
    }
    if (data.containsKey('complaint_received_time')) {
      context.handle(
        _complaintReceivedTimeMeta,
        complaintReceivedTime.isAcceptableOrUnknown(
          data['complaint_received_time']!,
          _complaintReceivedTimeMeta,
        ),
      );
    }
    if (data.containsKey('complaint_solved_time')) {
      context.handle(
        _complaintSolvedTimeMeta,
        complaintSolvedTime.isAcceptableOrUnknown(
          data['complaint_solved_time']!,
          _complaintSolvedTimeMeta,
        ),
      );
    }
    if (data.containsKey('customer_mobile')) {
      context.handle(
        _customerMobileMeta,
        customerMobile.isAcceptableOrUnknown(
          data['customer_mobile']!,
          _customerMobileMeta,
        ),
      );
    }
    if (data.containsKey('month')) {
      context.handle(
        _monthMeta,
        month.isAcceptableOrUnknown(data['month']!, _monthMeta),
      );
    } else if (isInserting) {
      context.missing(_monthMeta);
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    } else if (isInserting) {
      context.missing(_yearMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {slNo};
  @override
  ComplaintEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ComplaintEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      slNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sl_no'],
      )!,
      complaintReceivedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}complaint_received_date'],
      )!,
      complaintNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}complaint_no'],
      )!,
      attendedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attended_by'],
      )!,
      productCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_code'],
      )!,
      chineseSLNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chinese_s_l_no'],
      ),
      warrantyDetails: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}warranty_details'],
      ),
      repeatedComplaint: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}repeated_complaint'],
      )!,
      noOfTimes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}no_of_times'],
      ),
      dealerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dealer_name'],
      )!,
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
      location: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location'],
      )!,
      problemObserved: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}problem_observed'],
      )!,
      partsReplaced: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parts_replaced'],
      ),
      remarks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remarks'],
      ),
      serviceCostSpent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}service_cost_spent'],
      ),
      serviceChargeReceived: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}service_charge_received'],
      ),
      invDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}inv_date'],
      ),
      receiptNoInvNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receipt_no_inv_no'],
      ),
      totalMachineRunHours: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_machine_run_hours'],
      ),
      complaintSolvedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}complaint_solved_date'],
      ),
      complaintReceivedTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}complaint_received_time'],
      ),
      complaintSolvedTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}complaint_solved_time'],
      ),
      customerMobile: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_mobile'],
      ),
      month: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}month'],
      )!,
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      )!,
    );
  }

  @override
  $ComplaintEntriesTable createAlias(String alias) {
    return $ComplaintEntriesTable(attachedDatabase, alias);
  }
}

class ComplaintEntry extends DataClass implements Insertable<ComplaintEntry> {
  final String id;
  final int slNo;
  final DateTime complaintReceivedDate;
  final String complaintNo;
  final String attendedBy;
  final String productCode;
  final String? chineseSLNo;
  final String? warrantyDetails;
  final bool repeatedComplaint;
  final int? noOfTimes;
  final String dealerName;
  final String state;
  final String location;
  final String problemObserved;
  final String? partsReplaced;
  final String? remarks;
  final double? serviceCostSpent;
  final double? serviceChargeReceived;
  final DateTime? invDate;
  final String? receiptNoInvNo;
  final double? totalMachineRunHours;
  final DateTime? complaintSolvedDate;
  final String? complaintReceivedTime;
  final String? complaintSolvedTime;
  final String? customerMobile;
  final int month;
  final int year;
  const ComplaintEntry({
    required this.id,
    required this.slNo,
    required this.complaintReceivedDate,
    required this.complaintNo,
    required this.attendedBy,
    required this.productCode,
    this.chineseSLNo,
    this.warrantyDetails,
    required this.repeatedComplaint,
    this.noOfTimes,
    required this.dealerName,
    required this.state,
    required this.location,
    required this.problemObserved,
    this.partsReplaced,
    this.remarks,
    this.serviceCostSpent,
    this.serviceChargeReceived,
    this.invDate,
    this.receiptNoInvNo,
    this.totalMachineRunHours,
    this.complaintSolvedDate,
    this.complaintReceivedTime,
    this.complaintSolvedTime,
    this.customerMobile,
    required this.month,
    required this.year,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sl_no'] = Variable<int>(slNo);
    map['complaint_received_date'] = Variable<DateTime>(complaintReceivedDate);
    map['complaint_no'] = Variable<String>(complaintNo);
    map['attended_by'] = Variable<String>(attendedBy);
    map['product_code'] = Variable<String>(productCode);
    if (!nullToAbsent || chineseSLNo != null) {
      map['chinese_s_l_no'] = Variable<String>(chineseSLNo);
    }
    if (!nullToAbsent || warrantyDetails != null) {
      map['warranty_details'] = Variable<String>(warrantyDetails);
    }
    map['repeated_complaint'] = Variable<bool>(repeatedComplaint);
    if (!nullToAbsent || noOfTimes != null) {
      map['no_of_times'] = Variable<int>(noOfTimes);
    }
    map['dealer_name'] = Variable<String>(dealerName);
    map['state'] = Variable<String>(state);
    map['location'] = Variable<String>(location);
    map['problem_observed'] = Variable<String>(problemObserved);
    if (!nullToAbsent || partsReplaced != null) {
      map['parts_replaced'] = Variable<String>(partsReplaced);
    }
    if (!nullToAbsent || remarks != null) {
      map['remarks'] = Variable<String>(remarks);
    }
    if (!nullToAbsent || serviceCostSpent != null) {
      map['service_cost_spent'] = Variable<double>(serviceCostSpent);
    }
    if (!nullToAbsent || serviceChargeReceived != null) {
      map['service_charge_received'] = Variable<double>(serviceChargeReceived);
    }
    if (!nullToAbsent || invDate != null) {
      map['inv_date'] = Variable<DateTime>(invDate);
    }
    if (!nullToAbsent || receiptNoInvNo != null) {
      map['receipt_no_inv_no'] = Variable<String>(receiptNoInvNo);
    }
    if (!nullToAbsent || totalMachineRunHours != null) {
      map['total_machine_run_hours'] = Variable<double>(totalMachineRunHours);
    }
    if (!nullToAbsent || complaintSolvedDate != null) {
      map['complaint_solved_date'] = Variable<DateTime>(complaintSolvedDate);
    }
    if (!nullToAbsent || complaintReceivedTime != null) {
      map['complaint_received_time'] = Variable<String>(complaintReceivedTime);
    }
    if (!nullToAbsent || complaintSolvedTime != null) {
      map['complaint_solved_time'] = Variable<String>(complaintSolvedTime);
    }
    if (!nullToAbsent || customerMobile != null) {
      map['customer_mobile'] = Variable<String>(customerMobile);
    }
    map['month'] = Variable<int>(month);
    map['year'] = Variable<int>(year);
    return map;
  }

  ComplaintEntriesCompanion toCompanion(bool nullToAbsent) {
    return ComplaintEntriesCompanion(
      id: Value(id),
      slNo: Value(slNo),
      complaintReceivedDate: Value(complaintReceivedDate),
      complaintNo: Value(complaintNo),
      attendedBy: Value(attendedBy),
      productCode: Value(productCode),
      chineseSLNo: chineseSLNo == null && nullToAbsent
          ? const Value.absent()
          : Value(chineseSLNo),
      warrantyDetails: warrantyDetails == null && nullToAbsent
          ? const Value.absent()
          : Value(warrantyDetails),
      repeatedComplaint: Value(repeatedComplaint),
      noOfTimes: noOfTimes == null && nullToAbsent
          ? const Value.absent()
          : Value(noOfTimes),
      dealerName: Value(dealerName),
      state: Value(state),
      location: Value(location),
      problemObserved: Value(problemObserved),
      partsReplaced: partsReplaced == null && nullToAbsent
          ? const Value.absent()
          : Value(partsReplaced),
      remarks: remarks == null && nullToAbsent
          ? const Value.absent()
          : Value(remarks),
      serviceCostSpent: serviceCostSpent == null && nullToAbsent
          ? const Value.absent()
          : Value(serviceCostSpent),
      serviceChargeReceived: serviceChargeReceived == null && nullToAbsent
          ? const Value.absent()
          : Value(serviceChargeReceived),
      invDate: invDate == null && nullToAbsent
          ? const Value.absent()
          : Value(invDate),
      receiptNoInvNo: receiptNoInvNo == null && nullToAbsent
          ? const Value.absent()
          : Value(receiptNoInvNo),
      totalMachineRunHours: totalMachineRunHours == null && nullToAbsent
          ? const Value.absent()
          : Value(totalMachineRunHours),
      complaintSolvedDate: complaintSolvedDate == null && nullToAbsent
          ? const Value.absent()
          : Value(complaintSolvedDate),
      complaintReceivedTime: complaintReceivedTime == null && nullToAbsent
          ? const Value.absent()
          : Value(complaintReceivedTime),
      complaintSolvedTime: complaintSolvedTime == null && nullToAbsent
          ? const Value.absent()
          : Value(complaintSolvedTime),
      customerMobile: customerMobile == null && nullToAbsent
          ? const Value.absent()
          : Value(customerMobile),
      month: Value(month),
      year: Value(year),
    );
  }

  factory ComplaintEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ComplaintEntry(
      id: serializer.fromJson<String>(json['id']),
      slNo: serializer.fromJson<int>(json['slNo']),
      complaintReceivedDate: serializer.fromJson<DateTime>(
        json['complaintReceivedDate'],
      ),
      complaintNo: serializer.fromJson<String>(json['complaintNo']),
      attendedBy: serializer.fromJson<String>(json['attendedBy']),
      productCode: serializer.fromJson<String>(json['productCode']),
      chineseSLNo: serializer.fromJson<String?>(json['chineseSLNo']),
      warrantyDetails: serializer.fromJson<String?>(json['warrantyDetails']),
      repeatedComplaint: serializer.fromJson<bool>(json['repeatedComplaint']),
      noOfTimes: serializer.fromJson<int?>(json['noOfTimes']),
      dealerName: serializer.fromJson<String>(json['dealerName']),
      state: serializer.fromJson<String>(json['state']),
      location: serializer.fromJson<String>(json['location']),
      problemObserved: serializer.fromJson<String>(json['problemObserved']),
      partsReplaced: serializer.fromJson<String?>(json['partsReplaced']),
      remarks: serializer.fromJson<String?>(json['remarks']),
      serviceCostSpent: serializer.fromJson<double?>(json['serviceCostSpent']),
      serviceChargeReceived: serializer.fromJson<double?>(
        json['serviceChargeReceived'],
      ),
      invDate: serializer.fromJson<DateTime?>(json['invDate']),
      receiptNoInvNo: serializer.fromJson<String?>(json['receiptNoInvNo']),
      totalMachineRunHours: serializer.fromJson<double?>(
        json['totalMachineRunHours'],
      ),
      complaintSolvedDate: serializer.fromJson<DateTime?>(
        json['complaintSolvedDate'],
      ),
      complaintReceivedTime: serializer.fromJson<String?>(
        json['complaintReceivedTime'],
      ),
      complaintSolvedTime: serializer.fromJson<String?>(
        json['complaintSolvedTime'],
      ),
      customerMobile: serializer.fromJson<String?>(json['customerMobile']),
      month: serializer.fromJson<int>(json['month']),
      year: serializer.fromJson<int>(json['year']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'slNo': serializer.toJson<int>(slNo),
      'complaintReceivedDate': serializer.toJson<DateTime>(
        complaintReceivedDate,
      ),
      'complaintNo': serializer.toJson<String>(complaintNo),
      'attendedBy': serializer.toJson<String>(attendedBy),
      'productCode': serializer.toJson<String>(productCode),
      'chineseSLNo': serializer.toJson<String?>(chineseSLNo),
      'warrantyDetails': serializer.toJson<String?>(warrantyDetails),
      'repeatedComplaint': serializer.toJson<bool>(repeatedComplaint),
      'noOfTimes': serializer.toJson<int?>(noOfTimes),
      'dealerName': serializer.toJson<String>(dealerName),
      'state': serializer.toJson<String>(state),
      'location': serializer.toJson<String>(location),
      'problemObserved': serializer.toJson<String>(problemObserved),
      'partsReplaced': serializer.toJson<String?>(partsReplaced),
      'remarks': serializer.toJson<String?>(remarks),
      'serviceCostSpent': serializer.toJson<double?>(serviceCostSpent),
      'serviceChargeReceived': serializer.toJson<double?>(
        serviceChargeReceived,
      ),
      'invDate': serializer.toJson<DateTime?>(invDate),
      'receiptNoInvNo': serializer.toJson<String?>(receiptNoInvNo),
      'totalMachineRunHours': serializer.toJson<double?>(totalMachineRunHours),
      'complaintSolvedDate': serializer.toJson<DateTime?>(complaintSolvedDate),
      'complaintReceivedTime': serializer.toJson<String?>(
        complaintReceivedTime,
      ),
      'complaintSolvedTime': serializer.toJson<String?>(complaintSolvedTime),
      'customerMobile': serializer.toJson<String?>(customerMobile),
      'month': serializer.toJson<int>(month),
      'year': serializer.toJson<int>(year),
    };
  }

  ComplaintEntry copyWith({
    String? id,
    int? slNo,
    DateTime? complaintReceivedDate,
    String? complaintNo,
    String? attendedBy,
    String? productCode,
    Value<String?> chineseSLNo = const Value.absent(),
    Value<String?> warrantyDetails = const Value.absent(),
    bool? repeatedComplaint,
    Value<int?> noOfTimes = const Value.absent(),
    String? dealerName,
    String? state,
    String? location,
    String? problemObserved,
    Value<String?> partsReplaced = const Value.absent(),
    Value<String?> remarks = const Value.absent(),
    Value<double?> serviceCostSpent = const Value.absent(),
    Value<double?> serviceChargeReceived = const Value.absent(),
    Value<DateTime?> invDate = const Value.absent(),
    Value<String?> receiptNoInvNo = const Value.absent(),
    Value<double?> totalMachineRunHours = const Value.absent(),
    Value<DateTime?> complaintSolvedDate = const Value.absent(),
    Value<String?> complaintReceivedTime = const Value.absent(),
    Value<String?> complaintSolvedTime = const Value.absent(),
    Value<String?> customerMobile = const Value.absent(),
    int? month,
    int? year,
  }) => ComplaintEntry(
    id: id ?? this.id,
    slNo: slNo ?? this.slNo,
    complaintReceivedDate: complaintReceivedDate ?? this.complaintReceivedDate,
    complaintNo: complaintNo ?? this.complaintNo,
    attendedBy: attendedBy ?? this.attendedBy,
    productCode: productCode ?? this.productCode,
    chineseSLNo: chineseSLNo.present ? chineseSLNo.value : this.chineseSLNo,
    warrantyDetails: warrantyDetails.present
        ? warrantyDetails.value
        : this.warrantyDetails,
    repeatedComplaint: repeatedComplaint ?? this.repeatedComplaint,
    noOfTimes: noOfTimes.present ? noOfTimes.value : this.noOfTimes,
    dealerName: dealerName ?? this.dealerName,
    state: state ?? this.state,
    location: location ?? this.location,
    problemObserved: problemObserved ?? this.problemObserved,
    partsReplaced: partsReplaced.present
        ? partsReplaced.value
        : this.partsReplaced,
    remarks: remarks.present ? remarks.value : this.remarks,
    serviceCostSpent: serviceCostSpent.present
        ? serviceCostSpent.value
        : this.serviceCostSpent,
    serviceChargeReceived: serviceChargeReceived.present
        ? serviceChargeReceived.value
        : this.serviceChargeReceived,
    invDate: invDate.present ? invDate.value : this.invDate,
    receiptNoInvNo: receiptNoInvNo.present
        ? receiptNoInvNo.value
        : this.receiptNoInvNo,
    totalMachineRunHours: totalMachineRunHours.present
        ? totalMachineRunHours.value
        : this.totalMachineRunHours,
    complaintSolvedDate: complaintSolvedDate.present
        ? complaintSolvedDate.value
        : this.complaintSolvedDate,
    complaintReceivedTime: complaintReceivedTime.present
        ? complaintReceivedTime.value
        : this.complaintReceivedTime,
    complaintSolvedTime: complaintSolvedTime.present
        ? complaintSolvedTime.value
        : this.complaintSolvedTime,
    customerMobile: customerMobile.present
        ? customerMobile.value
        : this.customerMobile,
    month: month ?? this.month,
    year: year ?? this.year,
  );
  ComplaintEntry copyWithCompanion(ComplaintEntriesCompanion data) {
    return ComplaintEntry(
      id: data.id.present ? data.id.value : this.id,
      slNo: data.slNo.present ? data.slNo.value : this.slNo,
      complaintReceivedDate: data.complaintReceivedDate.present
          ? data.complaintReceivedDate.value
          : this.complaintReceivedDate,
      complaintNo: data.complaintNo.present
          ? data.complaintNo.value
          : this.complaintNo,
      attendedBy: data.attendedBy.present
          ? data.attendedBy.value
          : this.attendedBy,
      productCode: data.productCode.present
          ? data.productCode.value
          : this.productCode,
      chineseSLNo: data.chineseSLNo.present
          ? data.chineseSLNo.value
          : this.chineseSLNo,
      warrantyDetails: data.warrantyDetails.present
          ? data.warrantyDetails.value
          : this.warrantyDetails,
      repeatedComplaint: data.repeatedComplaint.present
          ? data.repeatedComplaint.value
          : this.repeatedComplaint,
      noOfTimes: data.noOfTimes.present ? data.noOfTimes.value : this.noOfTimes,
      dealerName: data.dealerName.present
          ? data.dealerName.value
          : this.dealerName,
      state: data.state.present ? data.state.value : this.state,
      location: data.location.present ? data.location.value : this.location,
      problemObserved: data.problemObserved.present
          ? data.problemObserved.value
          : this.problemObserved,
      partsReplaced: data.partsReplaced.present
          ? data.partsReplaced.value
          : this.partsReplaced,
      remarks: data.remarks.present ? data.remarks.value : this.remarks,
      serviceCostSpent: data.serviceCostSpent.present
          ? data.serviceCostSpent.value
          : this.serviceCostSpent,
      serviceChargeReceived: data.serviceChargeReceived.present
          ? data.serviceChargeReceived.value
          : this.serviceChargeReceived,
      invDate: data.invDate.present ? data.invDate.value : this.invDate,
      receiptNoInvNo: data.receiptNoInvNo.present
          ? data.receiptNoInvNo.value
          : this.receiptNoInvNo,
      totalMachineRunHours: data.totalMachineRunHours.present
          ? data.totalMachineRunHours.value
          : this.totalMachineRunHours,
      complaintSolvedDate: data.complaintSolvedDate.present
          ? data.complaintSolvedDate.value
          : this.complaintSolvedDate,
      complaintReceivedTime: data.complaintReceivedTime.present
          ? data.complaintReceivedTime.value
          : this.complaintReceivedTime,
      complaintSolvedTime: data.complaintSolvedTime.present
          ? data.complaintSolvedTime.value
          : this.complaintSolvedTime,
      customerMobile: data.customerMobile.present
          ? data.customerMobile.value
          : this.customerMobile,
      month: data.month.present ? data.month.value : this.month,
      year: data.year.present ? data.year.value : this.year,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ComplaintEntry(')
          ..write('id: $id, ')
          ..write('slNo: $slNo, ')
          ..write('complaintReceivedDate: $complaintReceivedDate, ')
          ..write('complaintNo: $complaintNo, ')
          ..write('attendedBy: $attendedBy, ')
          ..write('productCode: $productCode, ')
          ..write('chineseSLNo: $chineseSLNo, ')
          ..write('warrantyDetails: $warrantyDetails, ')
          ..write('repeatedComplaint: $repeatedComplaint, ')
          ..write('noOfTimes: $noOfTimes, ')
          ..write('dealerName: $dealerName, ')
          ..write('state: $state, ')
          ..write('location: $location, ')
          ..write('problemObserved: $problemObserved, ')
          ..write('partsReplaced: $partsReplaced, ')
          ..write('remarks: $remarks, ')
          ..write('serviceCostSpent: $serviceCostSpent, ')
          ..write('serviceChargeReceived: $serviceChargeReceived, ')
          ..write('invDate: $invDate, ')
          ..write('receiptNoInvNo: $receiptNoInvNo, ')
          ..write('totalMachineRunHours: $totalMachineRunHours, ')
          ..write('complaintSolvedDate: $complaintSolvedDate, ')
          ..write('complaintReceivedTime: $complaintReceivedTime, ')
          ..write('complaintSolvedTime: $complaintSolvedTime, ')
          ..write('customerMobile: $customerMobile, ')
          ..write('month: $month, ')
          ..write('year: $year')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    slNo,
    complaintReceivedDate,
    complaintNo,
    attendedBy,
    productCode,
    chineseSLNo,
    warrantyDetails,
    repeatedComplaint,
    noOfTimes,
    dealerName,
    state,
    location,
    problemObserved,
    partsReplaced,
    remarks,
    serviceCostSpent,
    serviceChargeReceived,
    invDate,
    receiptNoInvNo,
    totalMachineRunHours,
    complaintSolvedDate,
    complaintReceivedTime,
    complaintSolvedTime,
    customerMobile,
    month,
    year,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ComplaintEntry &&
          other.id == this.id &&
          other.slNo == this.slNo &&
          other.complaintReceivedDate == this.complaintReceivedDate &&
          other.complaintNo == this.complaintNo &&
          other.attendedBy == this.attendedBy &&
          other.productCode == this.productCode &&
          other.chineseSLNo == this.chineseSLNo &&
          other.warrantyDetails == this.warrantyDetails &&
          other.repeatedComplaint == this.repeatedComplaint &&
          other.noOfTimes == this.noOfTimes &&
          other.dealerName == this.dealerName &&
          other.state == this.state &&
          other.location == this.location &&
          other.problemObserved == this.problemObserved &&
          other.partsReplaced == this.partsReplaced &&
          other.remarks == this.remarks &&
          other.serviceCostSpent == this.serviceCostSpent &&
          other.serviceChargeReceived == this.serviceChargeReceived &&
          other.invDate == this.invDate &&
          other.receiptNoInvNo == this.receiptNoInvNo &&
          other.totalMachineRunHours == this.totalMachineRunHours &&
          other.complaintSolvedDate == this.complaintSolvedDate &&
          other.complaintReceivedTime == this.complaintReceivedTime &&
          other.complaintSolvedTime == this.complaintSolvedTime &&
          other.customerMobile == this.customerMobile &&
          other.month == this.month &&
          other.year == this.year);
}

class ComplaintEntriesCompanion extends UpdateCompanion<ComplaintEntry> {
  final Value<String> id;
  final Value<int> slNo;
  final Value<DateTime> complaintReceivedDate;
  final Value<String> complaintNo;
  final Value<String> attendedBy;
  final Value<String> productCode;
  final Value<String?> chineseSLNo;
  final Value<String?> warrantyDetails;
  final Value<bool> repeatedComplaint;
  final Value<int?> noOfTimes;
  final Value<String> dealerName;
  final Value<String> state;
  final Value<String> location;
  final Value<String> problemObserved;
  final Value<String?> partsReplaced;
  final Value<String?> remarks;
  final Value<double?> serviceCostSpent;
  final Value<double?> serviceChargeReceived;
  final Value<DateTime?> invDate;
  final Value<String?> receiptNoInvNo;
  final Value<double?> totalMachineRunHours;
  final Value<DateTime?> complaintSolvedDate;
  final Value<String?> complaintReceivedTime;
  final Value<String?> complaintSolvedTime;
  final Value<String?> customerMobile;
  final Value<int> month;
  final Value<int> year;
  const ComplaintEntriesCompanion({
    this.id = const Value.absent(),
    this.slNo = const Value.absent(),
    this.complaintReceivedDate = const Value.absent(),
    this.complaintNo = const Value.absent(),
    this.attendedBy = const Value.absent(),
    this.productCode = const Value.absent(),
    this.chineseSLNo = const Value.absent(),
    this.warrantyDetails = const Value.absent(),
    this.repeatedComplaint = const Value.absent(),
    this.noOfTimes = const Value.absent(),
    this.dealerName = const Value.absent(),
    this.state = const Value.absent(),
    this.location = const Value.absent(),
    this.problemObserved = const Value.absent(),
    this.partsReplaced = const Value.absent(),
    this.remarks = const Value.absent(),
    this.serviceCostSpent = const Value.absent(),
    this.serviceChargeReceived = const Value.absent(),
    this.invDate = const Value.absent(),
    this.receiptNoInvNo = const Value.absent(),
    this.totalMachineRunHours = const Value.absent(),
    this.complaintSolvedDate = const Value.absent(),
    this.complaintReceivedTime = const Value.absent(),
    this.complaintSolvedTime = const Value.absent(),
    this.customerMobile = const Value.absent(),
    this.month = const Value.absent(),
    this.year = const Value.absent(),
  });
  ComplaintEntriesCompanion.insert({
    required String id,
    this.slNo = const Value.absent(),
    required DateTime complaintReceivedDate,
    required String complaintNo,
    required String attendedBy,
    required String productCode,
    this.chineseSLNo = const Value.absent(),
    this.warrantyDetails = const Value.absent(),
    required bool repeatedComplaint,
    this.noOfTimes = const Value.absent(),
    required String dealerName,
    required String state,
    required String location,
    required String problemObserved,
    this.partsReplaced = const Value.absent(),
    this.remarks = const Value.absent(),
    this.serviceCostSpent = const Value.absent(),
    this.serviceChargeReceived = const Value.absent(),
    this.invDate = const Value.absent(),
    this.receiptNoInvNo = const Value.absent(),
    this.totalMachineRunHours = const Value.absent(),
    this.complaintSolvedDate = const Value.absent(),
    this.complaintReceivedTime = const Value.absent(),
    this.complaintSolvedTime = const Value.absent(),
    this.customerMobile = const Value.absent(),
    required int month,
    required int year,
  }) : id = Value(id),
       complaintReceivedDate = Value(complaintReceivedDate),
       complaintNo = Value(complaintNo),
       attendedBy = Value(attendedBy),
       productCode = Value(productCode),
       repeatedComplaint = Value(repeatedComplaint),
       dealerName = Value(dealerName),
       state = Value(state),
       location = Value(location),
       problemObserved = Value(problemObserved),
       month = Value(month),
       year = Value(year);
  static Insertable<ComplaintEntry> custom({
    Expression<String>? id,
    Expression<int>? slNo,
    Expression<DateTime>? complaintReceivedDate,
    Expression<String>? complaintNo,
    Expression<String>? attendedBy,
    Expression<String>? productCode,
    Expression<String>? chineseSLNo,
    Expression<String>? warrantyDetails,
    Expression<bool>? repeatedComplaint,
    Expression<int>? noOfTimes,
    Expression<String>? dealerName,
    Expression<String>? state,
    Expression<String>? location,
    Expression<String>? problemObserved,
    Expression<String>? partsReplaced,
    Expression<String>? remarks,
    Expression<double>? serviceCostSpent,
    Expression<double>? serviceChargeReceived,
    Expression<DateTime>? invDate,
    Expression<String>? receiptNoInvNo,
    Expression<double>? totalMachineRunHours,
    Expression<DateTime>? complaintSolvedDate,
    Expression<String>? complaintReceivedTime,
    Expression<String>? complaintSolvedTime,
    Expression<String>? customerMobile,
    Expression<int>? month,
    Expression<int>? year,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slNo != null) 'sl_no': slNo,
      if (complaintReceivedDate != null)
        'complaint_received_date': complaintReceivedDate,
      if (complaintNo != null) 'complaint_no': complaintNo,
      if (attendedBy != null) 'attended_by': attendedBy,
      if (productCode != null) 'product_code': productCode,
      if (chineseSLNo != null) 'chinese_s_l_no': chineseSLNo,
      if (warrantyDetails != null) 'warranty_details': warrantyDetails,
      if (repeatedComplaint != null) 'repeated_complaint': repeatedComplaint,
      if (noOfTimes != null) 'no_of_times': noOfTimes,
      if (dealerName != null) 'dealer_name': dealerName,
      if (state != null) 'state': state,
      if (location != null) 'location': location,
      if (problemObserved != null) 'problem_observed': problemObserved,
      if (partsReplaced != null) 'parts_replaced': partsReplaced,
      if (remarks != null) 'remarks': remarks,
      if (serviceCostSpent != null) 'service_cost_spent': serviceCostSpent,
      if (serviceChargeReceived != null)
        'service_charge_received': serviceChargeReceived,
      if (invDate != null) 'inv_date': invDate,
      if (receiptNoInvNo != null) 'receipt_no_inv_no': receiptNoInvNo,
      if (totalMachineRunHours != null)
        'total_machine_run_hours': totalMachineRunHours,
      if (complaintSolvedDate != null)
        'complaint_solved_date': complaintSolvedDate,
      if (complaintReceivedTime != null)
        'complaint_received_time': complaintReceivedTime,
      if (complaintSolvedTime != null)
        'complaint_solved_time': complaintSolvedTime,
      if (customerMobile != null) 'customer_mobile': customerMobile,
      if (month != null) 'month': month,
      if (year != null) 'year': year,
    });
  }

  ComplaintEntriesCompanion copyWith({
    Value<String>? id,
    Value<int>? slNo,
    Value<DateTime>? complaintReceivedDate,
    Value<String>? complaintNo,
    Value<String>? attendedBy,
    Value<String>? productCode,
    Value<String?>? chineseSLNo,
    Value<String?>? warrantyDetails,
    Value<bool>? repeatedComplaint,
    Value<int?>? noOfTimes,
    Value<String>? dealerName,
    Value<String>? state,
    Value<String>? location,
    Value<String>? problemObserved,
    Value<String?>? partsReplaced,
    Value<String?>? remarks,
    Value<double?>? serviceCostSpent,
    Value<double?>? serviceChargeReceived,
    Value<DateTime?>? invDate,
    Value<String?>? receiptNoInvNo,
    Value<double?>? totalMachineRunHours,
    Value<DateTime?>? complaintSolvedDate,
    Value<String?>? complaintReceivedTime,
    Value<String?>? complaintSolvedTime,
    Value<String?>? customerMobile,
    Value<int>? month,
    Value<int>? year,
  }) {
    return ComplaintEntriesCompanion(
      id: id ?? this.id,
      slNo: slNo ?? this.slNo,
      complaintReceivedDate:
          complaintReceivedDate ?? this.complaintReceivedDate,
      complaintNo: complaintNo ?? this.complaintNo,
      attendedBy: attendedBy ?? this.attendedBy,
      productCode: productCode ?? this.productCode,
      chineseSLNo: chineseSLNo ?? this.chineseSLNo,
      warrantyDetails: warrantyDetails ?? this.warrantyDetails,
      repeatedComplaint: repeatedComplaint ?? this.repeatedComplaint,
      noOfTimes: noOfTimes ?? this.noOfTimes,
      dealerName: dealerName ?? this.dealerName,
      state: state ?? this.state,
      location: location ?? this.location,
      problemObserved: problemObserved ?? this.problemObserved,
      partsReplaced: partsReplaced ?? this.partsReplaced,
      remarks: remarks ?? this.remarks,
      serviceCostSpent: serviceCostSpent ?? this.serviceCostSpent,
      serviceChargeReceived:
          serviceChargeReceived ?? this.serviceChargeReceived,
      invDate: invDate ?? this.invDate,
      receiptNoInvNo: receiptNoInvNo ?? this.receiptNoInvNo,
      totalMachineRunHours: totalMachineRunHours ?? this.totalMachineRunHours,
      complaintSolvedDate: complaintSolvedDate ?? this.complaintSolvedDate,
      complaintReceivedTime:
          complaintReceivedTime ?? this.complaintReceivedTime,
      complaintSolvedTime: complaintSolvedTime ?? this.complaintSolvedTime,
      customerMobile: customerMobile ?? this.customerMobile,
      month: month ?? this.month,
      year: year ?? this.year,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (slNo.present) {
      map['sl_no'] = Variable<int>(slNo.value);
    }
    if (complaintReceivedDate.present) {
      map['complaint_received_date'] = Variable<DateTime>(
        complaintReceivedDate.value,
      );
    }
    if (complaintNo.present) {
      map['complaint_no'] = Variable<String>(complaintNo.value);
    }
    if (attendedBy.present) {
      map['attended_by'] = Variable<String>(attendedBy.value);
    }
    if (productCode.present) {
      map['product_code'] = Variable<String>(productCode.value);
    }
    if (chineseSLNo.present) {
      map['chinese_s_l_no'] = Variable<String>(chineseSLNo.value);
    }
    if (warrantyDetails.present) {
      map['warranty_details'] = Variable<String>(warrantyDetails.value);
    }
    if (repeatedComplaint.present) {
      map['repeated_complaint'] = Variable<bool>(repeatedComplaint.value);
    }
    if (noOfTimes.present) {
      map['no_of_times'] = Variable<int>(noOfTimes.value);
    }
    if (dealerName.present) {
      map['dealer_name'] = Variable<String>(dealerName.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (problemObserved.present) {
      map['problem_observed'] = Variable<String>(problemObserved.value);
    }
    if (partsReplaced.present) {
      map['parts_replaced'] = Variable<String>(partsReplaced.value);
    }
    if (remarks.present) {
      map['remarks'] = Variable<String>(remarks.value);
    }
    if (serviceCostSpent.present) {
      map['service_cost_spent'] = Variable<double>(serviceCostSpent.value);
    }
    if (serviceChargeReceived.present) {
      map['service_charge_received'] = Variable<double>(
        serviceChargeReceived.value,
      );
    }
    if (invDate.present) {
      map['inv_date'] = Variable<DateTime>(invDate.value);
    }
    if (receiptNoInvNo.present) {
      map['receipt_no_inv_no'] = Variable<String>(receiptNoInvNo.value);
    }
    if (totalMachineRunHours.present) {
      map['total_machine_run_hours'] = Variable<double>(
        totalMachineRunHours.value,
      );
    }
    if (complaintSolvedDate.present) {
      map['complaint_solved_date'] = Variable<DateTime>(
        complaintSolvedDate.value,
      );
    }
    if (complaintReceivedTime.present) {
      map['complaint_received_time'] = Variable<String>(
        complaintReceivedTime.value,
      );
    }
    if (complaintSolvedTime.present) {
      map['complaint_solved_time'] = Variable<String>(
        complaintSolvedTime.value,
      );
    }
    if (customerMobile.present) {
      map['customer_mobile'] = Variable<String>(customerMobile.value);
    }
    if (month.present) {
      map['month'] = Variable<int>(month.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ComplaintEntriesCompanion(')
          ..write('id: $id, ')
          ..write('slNo: $slNo, ')
          ..write('complaintReceivedDate: $complaintReceivedDate, ')
          ..write('complaintNo: $complaintNo, ')
          ..write('attendedBy: $attendedBy, ')
          ..write('productCode: $productCode, ')
          ..write('chineseSLNo: $chineseSLNo, ')
          ..write('warrantyDetails: $warrantyDetails, ')
          ..write('repeatedComplaint: $repeatedComplaint, ')
          ..write('noOfTimes: $noOfTimes, ')
          ..write('dealerName: $dealerName, ')
          ..write('state: $state, ')
          ..write('location: $location, ')
          ..write('problemObserved: $problemObserved, ')
          ..write('partsReplaced: $partsReplaced, ')
          ..write('remarks: $remarks, ')
          ..write('serviceCostSpent: $serviceCostSpent, ')
          ..write('serviceChargeReceived: $serviceChargeReceived, ')
          ..write('invDate: $invDate, ')
          ..write('receiptNoInvNo: $receiptNoInvNo, ')
          ..write('totalMachineRunHours: $totalMachineRunHours, ')
          ..write('complaintSolvedDate: $complaintSolvedDate, ')
          ..write('complaintReceivedTime: $complaintReceivedTime, ')
          ..write('complaintSolvedTime: $complaintSolvedTime, ')
          ..write('customerMobile: $customerMobile, ')
          ..write('month: $month, ')
          ..write('year: $year')
          ..write(')'))
        .toString();
  }
}

class $RejectedSpareEntriesTable extends RejectedSpareEntries
    with TableInfo<$RejectedSpareEntriesTable, RejectedSpareEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RejectedSpareEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slNoMeta = const VerificationMeta('slNo');
  @override
  late final GeneratedColumn<int> slNo = GeneratedColumn<int>(
    'sl_no',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionOfFaultyMeta =
      const VerificationMeta('descriptionOfFaulty');
  @override
  late final GeneratedColumn<String> descriptionOfFaulty =
      GeneratedColumn<String>(
        'description_of_faulty',
        aliasedName,
        false,
        type: DriftSqlType.string,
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
  static const VerificationMeta _monthMeta = const VerificationMeta('month');
  @override
  late final GeneratedColumn<int> month = GeneratedColumn<int>(
    'month',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    slNo,
    itemName,
    descriptionOfFaulty,
    quantity,
    month,
    year,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rejected_spare_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<RejectedSpareEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sl_no')) {
      context.handle(
        _slNoMeta,
        slNo.isAcceptableOrUnknown(data['sl_no']!, _slNoMeta),
      );
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
    }
    if (data.containsKey('description_of_faulty')) {
      context.handle(
        _descriptionOfFaultyMeta,
        descriptionOfFaulty.isAcceptableOrUnknown(
          data['description_of_faulty']!,
          _descriptionOfFaultyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionOfFaultyMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('month')) {
      context.handle(
        _monthMeta,
        month.isAcceptableOrUnknown(data['month']!, _monthMeta),
      );
    } else if (isInserting) {
      context.missing(_monthMeta);
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    } else if (isInserting) {
      context.missing(_yearMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {slNo};
  @override
  RejectedSpareEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RejectedSpareEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      slNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sl_no'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
      descriptionOfFaulty: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description_of_faulty'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      month: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}month'],
      )!,
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      )!,
    );
  }

  @override
  $RejectedSpareEntriesTable createAlias(String alias) {
    return $RejectedSpareEntriesTable(attachedDatabase, alias);
  }
}

class RejectedSpareEntry extends DataClass
    implements Insertable<RejectedSpareEntry> {
  final String id;
  final int slNo;
  final String itemName;
  final String descriptionOfFaulty;
  final int quantity;
  final int month;
  final int year;
  const RejectedSpareEntry({
    required this.id,
    required this.slNo,
    required this.itemName,
    required this.descriptionOfFaulty,
    required this.quantity,
    required this.month,
    required this.year,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sl_no'] = Variable<int>(slNo);
    map['item_name'] = Variable<String>(itemName);
    map['description_of_faulty'] = Variable<String>(descriptionOfFaulty);
    map['quantity'] = Variable<int>(quantity);
    map['month'] = Variable<int>(month);
    map['year'] = Variable<int>(year);
    return map;
  }

  RejectedSpareEntriesCompanion toCompanion(bool nullToAbsent) {
    return RejectedSpareEntriesCompanion(
      id: Value(id),
      slNo: Value(slNo),
      itemName: Value(itemName),
      descriptionOfFaulty: Value(descriptionOfFaulty),
      quantity: Value(quantity),
      month: Value(month),
      year: Value(year),
    );
  }

  factory RejectedSpareEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RejectedSpareEntry(
      id: serializer.fromJson<String>(json['id']),
      slNo: serializer.fromJson<int>(json['slNo']),
      itemName: serializer.fromJson<String>(json['itemName']),
      descriptionOfFaulty: serializer.fromJson<String>(
        json['descriptionOfFaulty'],
      ),
      quantity: serializer.fromJson<int>(json['quantity']),
      month: serializer.fromJson<int>(json['month']),
      year: serializer.fromJson<int>(json['year']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'slNo': serializer.toJson<int>(slNo),
      'itemName': serializer.toJson<String>(itemName),
      'descriptionOfFaulty': serializer.toJson<String>(descriptionOfFaulty),
      'quantity': serializer.toJson<int>(quantity),
      'month': serializer.toJson<int>(month),
      'year': serializer.toJson<int>(year),
    };
  }

  RejectedSpareEntry copyWith({
    String? id,
    int? slNo,
    String? itemName,
    String? descriptionOfFaulty,
    int? quantity,
    int? month,
    int? year,
  }) => RejectedSpareEntry(
    id: id ?? this.id,
    slNo: slNo ?? this.slNo,
    itemName: itemName ?? this.itemName,
    descriptionOfFaulty: descriptionOfFaulty ?? this.descriptionOfFaulty,
    quantity: quantity ?? this.quantity,
    month: month ?? this.month,
    year: year ?? this.year,
  );
  RejectedSpareEntry copyWithCompanion(RejectedSpareEntriesCompanion data) {
    return RejectedSpareEntry(
      id: data.id.present ? data.id.value : this.id,
      slNo: data.slNo.present ? data.slNo.value : this.slNo,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      descriptionOfFaulty: data.descriptionOfFaulty.present
          ? data.descriptionOfFaulty.value
          : this.descriptionOfFaulty,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      month: data.month.present ? data.month.value : this.month,
      year: data.year.present ? data.year.value : this.year,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RejectedSpareEntry(')
          ..write('id: $id, ')
          ..write('slNo: $slNo, ')
          ..write('itemName: $itemName, ')
          ..write('descriptionOfFaulty: $descriptionOfFaulty, ')
          ..write('quantity: $quantity, ')
          ..write('month: $month, ')
          ..write('year: $year')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    slNo,
    itemName,
    descriptionOfFaulty,
    quantity,
    month,
    year,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RejectedSpareEntry &&
          other.id == this.id &&
          other.slNo == this.slNo &&
          other.itemName == this.itemName &&
          other.descriptionOfFaulty == this.descriptionOfFaulty &&
          other.quantity == this.quantity &&
          other.month == this.month &&
          other.year == this.year);
}

class RejectedSpareEntriesCompanion
    extends UpdateCompanion<RejectedSpareEntry> {
  final Value<String> id;
  final Value<int> slNo;
  final Value<String> itemName;
  final Value<String> descriptionOfFaulty;
  final Value<int> quantity;
  final Value<int> month;
  final Value<int> year;
  const RejectedSpareEntriesCompanion({
    this.id = const Value.absent(),
    this.slNo = const Value.absent(),
    this.itemName = const Value.absent(),
    this.descriptionOfFaulty = const Value.absent(),
    this.quantity = const Value.absent(),
    this.month = const Value.absent(),
    this.year = const Value.absent(),
  });
  RejectedSpareEntriesCompanion.insert({
    required String id,
    this.slNo = const Value.absent(),
    required String itemName,
    required String descriptionOfFaulty,
    required int quantity,
    required int month,
    required int year,
  }) : id = Value(id),
       itemName = Value(itemName),
       descriptionOfFaulty = Value(descriptionOfFaulty),
       quantity = Value(quantity),
       month = Value(month),
       year = Value(year);
  static Insertable<RejectedSpareEntry> custom({
    Expression<String>? id,
    Expression<int>? slNo,
    Expression<String>? itemName,
    Expression<String>? descriptionOfFaulty,
    Expression<int>? quantity,
    Expression<int>? month,
    Expression<int>? year,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slNo != null) 'sl_no': slNo,
      if (itemName != null) 'item_name': itemName,
      if (descriptionOfFaulty != null)
        'description_of_faulty': descriptionOfFaulty,
      if (quantity != null) 'quantity': quantity,
      if (month != null) 'month': month,
      if (year != null) 'year': year,
    });
  }

  RejectedSpareEntriesCompanion copyWith({
    Value<String>? id,
    Value<int>? slNo,
    Value<String>? itemName,
    Value<String>? descriptionOfFaulty,
    Value<int>? quantity,
    Value<int>? month,
    Value<int>? year,
  }) {
    return RejectedSpareEntriesCompanion(
      id: id ?? this.id,
      slNo: slNo ?? this.slNo,
      itemName: itemName ?? this.itemName,
      descriptionOfFaulty: descriptionOfFaulty ?? this.descriptionOfFaulty,
      quantity: quantity ?? this.quantity,
      month: month ?? this.month,
      year: year ?? this.year,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (slNo.present) {
      map['sl_no'] = Variable<int>(slNo.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (descriptionOfFaulty.present) {
      map['description_of_faulty'] = Variable<String>(
        descriptionOfFaulty.value,
      );
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (month.present) {
      map['month'] = Variable<int>(month.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RejectedSpareEntriesCompanion(')
          ..write('id: $id, ')
          ..write('slNo: $slNo, ')
          ..write('itemName: $itemName, ')
          ..write('descriptionOfFaulty: $descriptionOfFaulty, ')
          ..write('quantity: $quantity, ')
          ..write('month: $month, ')
          ..write('year: $year')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ExpenseEntriesTable expenseEntries = $ExpenseEntriesTable(this);
  late final $ComplaintEntriesTable complaintEntries = $ComplaintEntriesTable(
    this,
  );
  late final $RejectedSpareEntriesTable rejectedSpareEntries =
      $RejectedSpareEntriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    expenseEntries,
    complaintEntries,
    rejectedSpareEntries,
  ];
}

typedef $$ExpenseEntriesTableCreateCompanionBuilder =
    ExpenseEntriesCompanion Function({
      required String id,
      required DateTime date,
      required String workedPlace,
      required String fromPlace,
      required String toPlace,
      required String customerName,
      required String dealerDistName,
      required String modeOfTravel,
      required double finalDistanceKm,
      Value<double?> trainBus,
      Value<double?> autoCab,
      Value<double?> hotelBill,
      Value<double?> foodExpense,
      Value<double?> miscExpenses,
      Value<String?> compt,
      Value<String?> machineSlNo,
      required double amount,
      Value<String?> remarks,
      required int month,
      required int year,
      Value<String?> attachments,
      Value<int> rowid,
    });
typedef $$ExpenseEntriesTableUpdateCompanionBuilder =
    ExpenseEntriesCompanion Function({
      Value<String> id,
      Value<DateTime> date,
      Value<String> workedPlace,
      Value<String> fromPlace,
      Value<String> toPlace,
      Value<String> customerName,
      Value<String> dealerDistName,
      Value<String> modeOfTravel,
      Value<double> finalDistanceKm,
      Value<double?> trainBus,
      Value<double?> autoCab,
      Value<double?> hotelBill,
      Value<double?> foodExpense,
      Value<double?> miscExpenses,
      Value<String?> compt,
      Value<String?> machineSlNo,
      Value<double> amount,
      Value<String?> remarks,
      Value<int> month,
      Value<int> year,
      Value<String?> attachments,
      Value<int> rowid,
    });

class $$ExpenseEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $ExpenseEntriesTable> {
  $$ExpenseEntriesTableFilterComposer({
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

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get workedPlace => $composableBuilder(
    column: $table.workedPlace,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fromPlace => $composableBuilder(
    column: $table.fromPlace,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get toPlace => $composableBuilder(
    column: $table.toPlace,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dealerDistName => $composableBuilder(
    column: $table.dealerDistName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modeOfTravel => $composableBuilder(
    column: $table.modeOfTravel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get finalDistanceKm => $composableBuilder(
    column: $table.finalDistanceKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get trainBus => $composableBuilder(
    column: $table.trainBus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get autoCab => $composableBuilder(
    column: $table.autoCab,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get hotelBill => $composableBuilder(
    column: $table.hotelBill,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get foodExpense => $composableBuilder(
    column: $table.foodExpense,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get miscExpenses => $composableBuilder(
    column: $table.miscExpenses,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get compt => $composableBuilder(
    column: $table.compt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get machineSlNo => $composableBuilder(
    column: $table.machineSlNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attachments => $composableBuilder(
    column: $table.attachments,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ExpenseEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExpenseEntriesTable> {
  $$ExpenseEntriesTableOrderingComposer({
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

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get workedPlace => $composableBuilder(
    column: $table.workedPlace,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fromPlace => $composableBuilder(
    column: $table.fromPlace,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get toPlace => $composableBuilder(
    column: $table.toPlace,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dealerDistName => $composableBuilder(
    column: $table.dealerDistName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modeOfTravel => $composableBuilder(
    column: $table.modeOfTravel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get finalDistanceKm => $composableBuilder(
    column: $table.finalDistanceKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get trainBus => $composableBuilder(
    column: $table.trainBus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get autoCab => $composableBuilder(
    column: $table.autoCab,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get hotelBill => $composableBuilder(
    column: $table.hotelBill,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get foodExpense => $composableBuilder(
    column: $table.foodExpense,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get miscExpenses => $composableBuilder(
    column: $table.miscExpenses,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get compt => $composableBuilder(
    column: $table.compt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get machineSlNo => $composableBuilder(
    column: $table.machineSlNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attachments => $composableBuilder(
    column: $table.attachments,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExpenseEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExpenseEntriesTable> {
  $$ExpenseEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get workedPlace => $composableBuilder(
    column: $table.workedPlace,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fromPlace =>
      $composableBuilder(column: $table.fromPlace, builder: (column) => column);

  GeneratedColumn<String> get toPlace =>
      $composableBuilder(column: $table.toPlace, builder: (column) => column);

  GeneratedColumn<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dealerDistName => $composableBuilder(
    column: $table.dealerDistName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get modeOfTravel => $composableBuilder(
    column: $table.modeOfTravel,
    builder: (column) => column,
  );

  GeneratedColumn<double> get finalDistanceKm => $composableBuilder(
    column: $table.finalDistanceKm,
    builder: (column) => column,
  );

  GeneratedColumn<double> get trainBus =>
      $composableBuilder(column: $table.trainBus, builder: (column) => column);

  GeneratedColumn<double> get autoCab =>
      $composableBuilder(column: $table.autoCab, builder: (column) => column);

  GeneratedColumn<double> get hotelBill =>
      $composableBuilder(column: $table.hotelBill, builder: (column) => column);

  GeneratedColumn<double> get foodExpense => $composableBuilder(
    column: $table.foodExpense,
    builder: (column) => column,
  );

  GeneratedColumn<double> get miscExpenses => $composableBuilder(
    column: $table.miscExpenses,
    builder: (column) => column,
  );

  GeneratedColumn<String> get compt =>
      $composableBuilder(column: $table.compt, builder: (column) => column);

  GeneratedColumn<String> get machineSlNo => $composableBuilder(
    column: $table.machineSlNo,
    builder: (column) => column,
  );

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get remarks =>
      $composableBuilder(column: $table.remarks, builder: (column) => column);

  GeneratedColumn<int> get month =>
      $composableBuilder(column: $table.month, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<String> get attachments => $composableBuilder(
    column: $table.attachments,
    builder: (column) => column,
  );
}

class $$ExpenseEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExpenseEntriesTable,
          ExpenseEntry,
          $$ExpenseEntriesTableFilterComposer,
          $$ExpenseEntriesTableOrderingComposer,
          $$ExpenseEntriesTableAnnotationComposer,
          $$ExpenseEntriesTableCreateCompanionBuilder,
          $$ExpenseEntriesTableUpdateCompanionBuilder,
          (
            ExpenseEntry,
            BaseReferences<_$AppDatabase, $ExpenseEntriesTable, ExpenseEntry>,
          ),
          ExpenseEntry,
          PrefetchHooks Function()
        > {
  $$ExpenseEntriesTableTableManager(
    _$AppDatabase db,
    $ExpenseEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExpenseEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExpenseEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExpenseEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> workedPlace = const Value.absent(),
                Value<String> fromPlace = const Value.absent(),
                Value<String> toPlace = const Value.absent(),
                Value<String> customerName = const Value.absent(),
                Value<String> dealerDistName = const Value.absent(),
                Value<String> modeOfTravel = const Value.absent(),
                Value<double> finalDistanceKm = const Value.absent(),
                Value<double?> trainBus = const Value.absent(),
                Value<double?> autoCab = const Value.absent(),
                Value<double?> hotelBill = const Value.absent(),
                Value<double?> foodExpense = const Value.absent(),
                Value<double?> miscExpenses = const Value.absent(),
                Value<String?> compt = const Value.absent(),
                Value<String?> machineSlNo = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<int> month = const Value.absent(),
                Value<int> year = const Value.absent(),
                Value<String?> attachments = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExpenseEntriesCompanion(
                id: id,
                date: date,
                workedPlace: workedPlace,
                fromPlace: fromPlace,
                toPlace: toPlace,
                customerName: customerName,
                dealerDistName: dealerDistName,
                modeOfTravel: modeOfTravel,
                finalDistanceKm: finalDistanceKm,
                trainBus: trainBus,
                autoCab: autoCab,
                hotelBill: hotelBill,
                foodExpense: foodExpense,
                miscExpenses: miscExpenses,
                compt: compt,
                machineSlNo: machineSlNo,
                amount: amount,
                remarks: remarks,
                month: month,
                year: year,
                attachments: attachments,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime date,
                required String workedPlace,
                required String fromPlace,
                required String toPlace,
                required String customerName,
                required String dealerDistName,
                required String modeOfTravel,
                required double finalDistanceKm,
                Value<double?> trainBus = const Value.absent(),
                Value<double?> autoCab = const Value.absent(),
                Value<double?> hotelBill = const Value.absent(),
                Value<double?> foodExpense = const Value.absent(),
                Value<double?> miscExpenses = const Value.absent(),
                Value<String?> compt = const Value.absent(),
                Value<String?> machineSlNo = const Value.absent(),
                required double amount,
                Value<String?> remarks = const Value.absent(),
                required int month,
                required int year,
                Value<String?> attachments = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExpenseEntriesCompanion.insert(
                id: id,
                date: date,
                workedPlace: workedPlace,
                fromPlace: fromPlace,
                toPlace: toPlace,
                customerName: customerName,
                dealerDistName: dealerDistName,
                modeOfTravel: modeOfTravel,
                finalDistanceKm: finalDistanceKm,
                trainBus: trainBus,
                autoCab: autoCab,
                hotelBill: hotelBill,
                foodExpense: foodExpense,
                miscExpenses: miscExpenses,
                compt: compt,
                machineSlNo: machineSlNo,
                amount: amount,
                remarks: remarks,
                month: month,
                year: year,
                attachments: attachments,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ExpenseEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExpenseEntriesTable,
      ExpenseEntry,
      $$ExpenseEntriesTableFilterComposer,
      $$ExpenseEntriesTableOrderingComposer,
      $$ExpenseEntriesTableAnnotationComposer,
      $$ExpenseEntriesTableCreateCompanionBuilder,
      $$ExpenseEntriesTableUpdateCompanionBuilder,
      (
        ExpenseEntry,
        BaseReferences<_$AppDatabase, $ExpenseEntriesTable, ExpenseEntry>,
      ),
      ExpenseEntry,
      PrefetchHooks Function()
    >;
typedef $$ComplaintEntriesTableCreateCompanionBuilder =
    ComplaintEntriesCompanion Function({
      required String id,
      Value<int> slNo,
      required DateTime complaintReceivedDate,
      required String complaintNo,
      required String attendedBy,
      required String productCode,
      Value<String?> chineseSLNo,
      Value<String?> warrantyDetails,
      required bool repeatedComplaint,
      Value<int?> noOfTimes,
      required String dealerName,
      required String state,
      required String location,
      required String problemObserved,
      Value<String?> partsReplaced,
      Value<String?> remarks,
      Value<double?> serviceCostSpent,
      Value<double?> serviceChargeReceived,
      Value<DateTime?> invDate,
      Value<String?> receiptNoInvNo,
      Value<double?> totalMachineRunHours,
      Value<DateTime?> complaintSolvedDate,
      Value<String?> complaintReceivedTime,
      Value<String?> complaintSolvedTime,
      Value<String?> customerMobile,
      required int month,
      required int year,
    });
typedef $$ComplaintEntriesTableUpdateCompanionBuilder =
    ComplaintEntriesCompanion Function({
      Value<String> id,
      Value<int> slNo,
      Value<DateTime> complaintReceivedDate,
      Value<String> complaintNo,
      Value<String> attendedBy,
      Value<String> productCode,
      Value<String?> chineseSLNo,
      Value<String?> warrantyDetails,
      Value<bool> repeatedComplaint,
      Value<int?> noOfTimes,
      Value<String> dealerName,
      Value<String> state,
      Value<String> location,
      Value<String> problemObserved,
      Value<String?> partsReplaced,
      Value<String?> remarks,
      Value<double?> serviceCostSpent,
      Value<double?> serviceChargeReceived,
      Value<DateTime?> invDate,
      Value<String?> receiptNoInvNo,
      Value<double?> totalMachineRunHours,
      Value<DateTime?> complaintSolvedDate,
      Value<String?> complaintReceivedTime,
      Value<String?> complaintSolvedTime,
      Value<String?> customerMobile,
      Value<int> month,
      Value<int> year,
    });

class $$ComplaintEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $ComplaintEntriesTable> {
  $$ComplaintEntriesTableFilterComposer({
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

  ColumnFilters<int> get slNo => $composableBuilder(
    column: $table.slNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get complaintReceivedDate => $composableBuilder(
    column: $table.complaintReceivedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get complaintNo => $composableBuilder(
    column: $table.complaintNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attendedBy => $composableBuilder(
    column: $table.attendedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get productCode => $composableBuilder(
    column: $table.productCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chineseSLNo => $composableBuilder(
    column: $table.chineseSLNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get warrantyDetails => $composableBuilder(
    column: $table.warrantyDetails,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get repeatedComplaint => $composableBuilder(
    column: $table.repeatedComplaint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get noOfTimes => $composableBuilder(
    column: $table.noOfTimes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dealerName => $composableBuilder(
    column: $table.dealerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get problemObserved => $composableBuilder(
    column: $table.problemObserved,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get partsReplaced => $composableBuilder(
    column: $table.partsReplaced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get serviceCostSpent => $composableBuilder(
    column: $table.serviceCostSpent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get serviceChargeReceived => $composableBuilder(
    column: $table.serviceChargeReceived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get invDate => $composableBuilder(
    column: $table.invDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get receiptNoInvNo => $composableBuilder(
    column: $table.receiptNoInvNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalMachineRunHours => $composableBuilder(
    column: $table.totalMachineRunHours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get complaintSolvedDate => $composableBuilder(
    column: $table.complaintSolvedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get complaintReceivedTime => $composableBuilder(
    column: $table.complaintReceivedTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get complaintSolvedTime => $composableBuilder(
    column: $table.complaintSolvedTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerMobile => $composableBuilder(
    column: $table.customerMobile,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ComplaintEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ComplaintEntriesTable> {
  $$ComplaintEntriesTableOrderingComposer({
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

  ColumnOrderings<int> get slNo => $composableBuilder(
    column: $table.slNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get complaintReceivedDate => $composableBuilder(
    column: $table.complaintReceivedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get complaintNo => $composableBuilder(
    column: $table.complaintNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attendedBy => $composableBuilder(
    column: $table.attendedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get productCode => $composableBuilder(
    column: $table.productCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chineseSLNo => $composableBuilder(
    column: $table.chineseSLNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get warrantyDetails => $composableBuilder(
    column: $table.warrantyDetails,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get repeatedComplaint => $composableBuilder(
    column: $table.repeatedComplaint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get noOfTimes => $composableBuilder(
    column: $table.noOfTimes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dealerName => $composableBuilder(
    column: $table.dealerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get problemObserved => $composableBuilder(
    column: $table.problemObserved,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get partsReplaced => $composableBuilder(
    column: $table.partsReplaced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get serviceCostSpent => $composableBuilder(
    column: $table.serviceCostSpent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get serviceChargeReceived => $composableBuilder(
    column: $table.serviceChargeReceived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get invDate => $composableBuilder(
    column: $table.invDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receiptNoInvNo => $composableBuilder(
    column: $table.receiptNoInvNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalMachineRunHours => $composableBuilder(
    column: $table.totalMachineRunHours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get complaintSolvedDate => $composableBuilder(
    column: $table.complaintSolvedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get complaintReceivedTime => $composableBuilder(
    column: $table.complaintReceivedTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get complaintSolvedTime => $composableBuilder(
    column: $table.complaintSolvedTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerMobile => $composableBuilder(
    column: $table.customerMobile,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ComplaintEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ComplaintEntriesTable> {
  $$ComplaintEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get slNo =>
      $composableBuilder(column: $table.slNo, builder: (column) => column);

  GeneratedColumn<DateTime> get complaintReceivedDate => $composableBuilder(
    column: $table.complaintReceivedDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get complaintNo => $composableBuilder(
    column: $table.complaintNo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get attendedBy => $composableBuilder(
    column: $table.attendedBy,
    builder: (column) => column,
  );

  GeneratedColumn<String> get productCode => $composableBuilder(
    column: $table.productCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get chineseSLNo => $composableBuilder(
    column: $table.chineseSLNo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get warrantyDetails => $composableBuilder(
    column: $table.warrantyDetails,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get repeatedComplaint => $composableBuilder(
    column: $table.repeatedComplaint,
    builder: (column) => column,
  );

  GeneratedColumn<int> get noOfTimes =>
      $composableBuilder(column: $table.noOfTimes, builder: (column) => column);

  GeneratedColumn<String> get dealerName => $composableBuilder(
    column: $table.dealerName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<String> get problemObserved => $composableBuilder(
    column: $table.problemObserved,
    builder: (column) => column,
  );

  GeneratedColumn<String> get partsReplaced => $composableBuilder(
    column: $table.partsReplaced,
    builder: (column) => column,
  );

  GeneratedColumn<String> get remarks =>
      $composableBuilder(column: $table.remarks, builder: (column) => column);

  GeneratedColumn<double> get serviceCostSpent => $composableBuilder(
    column: $table.serviceCostSpent,
    builder: (column) => column,
  );

  GeneratedColumn<double> get serviceChargeReceived => $composableBuilder(
    column: $table.serviceChargeReceived,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get invDate =>
      $composableBuilder(column: $table.invDate, builder: (column) => column);

  GeneratedColumn<String> get receiptNoInvNo => $composableBuilder(
    column: $table.receiptNoInvNo,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalMachineRunHours => $composableBuilder(
    column: $table.totalMachineRunHours,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get complaintSolvedDate => $composableBuilder(
    column: $table.complaintSolvedDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get complaintReceivedTime => $composableBuilder(
    column: $table.complaintReceivedTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get complaintSolvedTime => $composableBuilder(
    column: $table.complaintSolvedTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerMobile => $composableBuilder(
    column: $table.customerMobile,
    builder: (column) => column,
  );

  GeneratedColumn<int> get month =>
      $composableBuilder(column: $table.month, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);
}

class $$ComplaintEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ComplaintEntriesTable,
          ComplaintEntry,
          $$ComplaintEntriesTableFilterComposer,
          $$ComplaintEntriesTableOrderingComposer,
          $$ComplaintEntriesTableAnnotationComposer,
          $$ComplaintEntriesTableCreateCompanionBuilder,
          $$ComplaintEntriesTableUpdateCompanionBuilder,
          (
            ComplaintEntry,
            BaseReferences<
              _$AppDatabase,
              $ComplaintEntriesTable,
              ComplaintEntry
            >,
          ),
          ComplaintEntry,
          PrefetchHooks Function()
        > {
  $$ComplaintEntriesTableTableManager(
    _$AppDatabase db,
    $ComplaintEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ComplaintEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ComplaintEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ComplaintEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> slNo = const Value.absent(),
                Value<DateTime> complaintReceivedDate = const Value.absent(),
                Value<String> complaintNo = const Value.absent(),
                Value<String> attendedBy = const Value.absent(),
                Value<String> productCode = const Value.absent(),
                Value<String?> chineseSLNo = const Value.absent(),
                Value<String?> warrantyDetails = const Value.absent(),
                Value<bool> repeatedComplaint = const Value.absent(),
                Value<int?> noOfTimes = const Value.absent(),
                Value<String> dealerName = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<String> location = const Value.absent(),
                Value<String> problemObserved = const Value.absent(),
                Value<String?> partsReplaced = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<double?> serviceCostSpent = const Value.absent(),
                Value<double?> serviceChargeReceived = const Value.absent(),
                Value<DateTime?> invDate = const Value.absent(),
                Value<String?> receiptNoInvNo = const Value.absent(),
                Value<double?> totalMachineRunHours = const Value.absent(),
                Value<DateTime?> complaintSolvedDate = const Value.absent(),
                Value<String?> complaintReceivedTime = const Value.absent(),
                Value<String?> complaintSolvedTime = const Value.absent(),
                Value<String?> customerMobile = const Value.absent(),
                Value<int> month = const Value.absent(),
                Value<int> year = const Value.absent(),
              }) => ComplaintEntriesCompanion(
                id: id,
                slNo: slNo,
                complaintReceivedDate: complaintReceivedDate,
                complaintNo: complaintNo,
                attendedBy: attendedBy,
                productCode: productCode,
                chineseSLNo: chineseSLNo,
                warrantyDetails: warrantyDetails,
                repeatedComplaint: repeatedComplaint,
                noOfTimes: noOfTimes,
                dealerName: dealerName,
                state: state,
                location: location,
                problemObserved: problemObserved,
                partsReplaced: partsReplaced,
                remarks: remarks,
                serviceCostSpent: serviceCostSpent,
                serviceChargeReceived: serviceChargeReceived,
                invDate: invDate,
                receiptNoInvNo: receiptNoInvNo,
                totalMachineRunHours: totalMachineRunHours,
                complaintSolvedDate: complaintSolvedDate,
                complaintReceivedTime: complaintReceivedTime,
                complaintSolvedTime: complaintSolvedTime,
                customerMobile: customerMobile,
                month: month,
                year: year,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<int> slNo = const Value.absent(),
                required DateTime complaintReceivedDate,
                required String complaintNo,
                required String attendedBy,
                required String productCode,
                Value<String?> chineseSLNo = const Value.absent(),
                Value<String?> warrantyDetails = const Value.absent(),
                required bool repeatedComplaint,
                Value<int?> noOfTimes = const Value.absent(),
                required String dealerName,
                required String state,
                required String location,
                required String problemObserved,
                Value<String?> partsReplaced = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<double?> serviceCostSpent = const Value.absent(),
                Value<double?> serviceChargeReceived = const Value.absent(),
                Value<DateTime?> invDate = const Value.absent(),
                Value<String?> receiptNoInvNo = const Value.absent(),
                Value<double?> totalMachineRunHours = const Value.absent(),
                Value<DateTime?> complaintSolvedDate = const Value.absent(),
                Value<String?> complaintReceivedTime = const Value.absent(),
                Value<String?> complaintSolvedTime = const Value.absent(),
                Value<String?> customerMobile = const Value.absent(),
                required int month,
                required int year,
              }) => ComplaintEntriesCompanion.insert(
                id: id,
                slNo: slNo,
                complaintReceivedDate: complaintReceivedDate,
                complaintNo: complaintNo,
                attendedBy: attendedBy,
                productCode: productCode,
                chineseSLNo: chineseSLNo,
                warrantyDetails: warrantyDetails,
                repeatedComplaint: repeatedComplaint,
                noOfTimes: noOfTimes,
                dealerName: dealerName,
                state: state,
                location: location,
                problemObserved: problemObserved,
                partsReplaced: partsReplaced,
                remarks: remarks,
                serviceCostSpent: serviceCostSpent,
                serviceChargeReceived: serviceChargeReceived,
                invDate: invDate,
                receiptNoInvNo: receiptNoInvNo,
                totalMachineRunHours: totalMachineRunHours,
                complaintSolvedDate: complaintSolvedDate,
                complaintReceivedTime: complaintReceivedTime,
                complaintSolvedTime: complaintSolvedTime,
                customerMobile: customerMobile,
                month: month,
                year: year,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ComplaintEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ComplaintEntriesTable,
      ComplaintEntry,
      $$ComplaintEntriesTableFilterComposer,
      $$ComplaintEntriesTableOrderingComposer,
      $$ComplaintEntriesTableAnnotationComposer,
      $$ComplaintEntriesTableCreateCompanionBuilder,
      $$ComplaintEntriesTableUpdateCompanionBuilder,
      (
        ComplaintEntry,
        BaseReferences<_$AppDatabase, $ComplaintEntriesTable, ComplaintEntry>,
      ),
      ComplaintEntry,
      PrefetchHooks Function()
    >;
typedef $$RejectedSpareEntriesTableCreateCompanionBuilder =
    RejectedSpareEntriesCompanion Function({
      required String id,
      Value<int> slNo,
      required String itemName,
      required String descriptionOfFaulty,
      required int quantity,
      required int month,
      required int year,
    });
typedef $$RejectedSpareEntriesTableUpdateCompanionBuilder =
    RejectedSpareEntriesCompanion Function({
      Value<String> id,
      Value<int> slNo,
      Value<String> itemName,
      Value<String> descriptionOfFaulty,
      Value<int> quantity,
      Value<int> month,
      Value<int> year,
    });

class $$RejectedSpareEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $RejectedSpareEntriesTable> {
  $$RejectedSpareEntriesTableFilterComposer({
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

  ColumnFilters<int> get slNo => $composableBuilder(
    column: $table.slNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descriptionOfFaulty => $composableBuilder(
    column: $table.descriptionOfFaulty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RejectedSpareEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $RejectedSpareEntriesTable> {
  $$RejectedSpareEntriesTableOrderingComposer({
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

  ColumnOrderings<int> get slNo => $composableBuilder(
    column: $table.slNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descriptionOfFaulty => $composableBuilder(
    column: $table.descriptionOfFaulty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RejectedSpareEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RejectedSpareEntriesTable> {
  $$RejectedSpareEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get slNo =>
      $composableBuilder(column: $table.slNo, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<String> get descriptionOfFaulty => $composableBuilder(
    column: $table.descriptionOfFaulty,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get month =>
      $composableBuilder(column: $table.month, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);
}

class $$RejectedSpareEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RejectedSpareEntriesTable,
          RejectedSpareEntry,
          $$RejectedSpareEntriesTableFilterComposer,
          $$RejectedSpareEntriesTableOrderingComposer,
          $$RejectedSpareEntriesTableAnnotationComposer,
          $$RejectedSpareEntriesTableCreateCompanionBuilder,
          $$RejectedSpareEntriesTableUpdateCompanionBuilder,
          (
            RejectedSpareEntry,
            BaseReferences<
              _$AppDatabase,
              $RejectedSpareEntriesTable,
              RejectedSpareEntry
            >,
          ),
          RejectedSpareEntry,
          PrefetchHooks Function()
        > {
  $$RejectedSpareEntriesTableTableManager(
    _$AppDatabase db,
    $RejectedSpareEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RejectedSpareEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RejectedSpareEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$RejectedSpareEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> slNo = const Value.absent(),
                Value<String> itemName = const Value.absent(),
                Value<String> descriptionOfFaulty = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> month = const Value.absent(),
                Value<int> year = const Value.absent(),
              }) => RejectedSpareEntriesCompanion(
                id: id,
                slNo: slNo,
                itemName: itemName,
                descriptionOfFaulty: descriptionOfFaulty,
                quantity: quantity,
                month: month,
                year: year,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<int> slNo = const Value.absent(),
                required String itemName,
                required String descriptionOfFaulty,
                required int quantity,
                required int month,
                required int year,
              }) => RejectedSpareEntriesCompanion.insert(
                id: id,
                slNo: slNo,
                itemName: itemName,
                descriptionOfFaulty: descriptionOfFaulty,
                quantity: quantity,
                month: month,
                year: year,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RejectedSpareEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RejectedSpareEntriesTable,
      RejectedSpareEntry,
      $$RejectedSpareEntriesTableFilterComposer,
      $$RejectedSpareEntriesTableOrderingComposer,
      $$RejectedSpareEntriesTableAnnotationComposer,
      $$RejectedSpareEntriesTableCreateCompanionBuilder,
      $$RejectedSpareEntriesTableUpdateCompanionBuilder,
      (
        RejectedSpareEntry,
        BaseReferences<
          _$AppDatabase,
          $RejectedSpareEntriesTable,
          RejectedSpareEntry
        >,
      ),
      RejectedSpareEntry,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ExpenseEntriesTableTableManager get expenseEntries =>
      $$ExpenseEntriesTableTableManager(_db, _db.expenseEntries);
  $$ComplaintEntriesTableTableManager get complaintEntries =>
      $$ComplaintEntriesTableTableManager(_db, _db.complaintEntries);
  $$RejectedSpareEntriesTableTableManager get rejectedSpareEntries =>
      $$RejectedSpareEntriesTableTableManager(_db, _db.rejectedSpareEntries);
}
