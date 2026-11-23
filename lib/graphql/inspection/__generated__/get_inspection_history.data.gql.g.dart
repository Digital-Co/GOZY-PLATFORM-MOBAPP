// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_inspection_history.data.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GgetInspectionHistoryData> _$ggetInspectionHistoryDataSerializer =
    new _$GgetInspectionHistoryDataSerializer();
Serializer<GgetInspectionHistoryData_getInspectionHistory>
    _$ggetInspectionHistoryDataGetInspectionHistorySerializer =
    new _$GgetInspectionHistoryData_getInspectionHistorySerializer();
Serializer<GgetInspectionHistoryData_getInspectionHistory_results>
    _$ggetInspectionHistoryDataGetInspectionHistoryResultsSerializer =
    new _$GgetInspectionHistoryData_getInspectionHistory_resultsSerializer();
Serializer<GgetInspectionHistoryData_getInspectionHistory_results_changes>
    _$ggetInspectionHistoryDataGetInspectionHistoryResultsChangesSerializer =
    new _$GgetInspectionHistoryData_getInspectionHistory_results_changesSerializer();

class _$GgetInspectionHistoryDataSerializer
    implements StructuredSerializer<GgetInspectionHistoryData> {
  @override
  final Iterable<Type> types = const [
    GgetInspectionHistoryData,
    _$GgetInspectionHistoryData
  ];
  @override
  final String wireName = 'GgetInspectionHistoryData';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GgetInspectionHistoryData object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.getInspectionHistory;
    if (value != null) {
      result
        ..add('getInspectionHistory')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                GgetInspectionHistoryData_getInspectionHistory)));
    }
    return result;
  }

  @override
  GgetInspectionHistoryData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GgetInspectionHistoryDataBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'getInspectionHistory':
          result.getInspectionHistory.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GgetInspectionHistoryData_getInspectionHistory))!
              as GgetInspectionHistoryData_getInspectionHistory);
          break;
      }
    }

    return result.build();
  }
}

class _$GgetInspectionHistoryData_getInspectionHistorySerializer
    implements
        StructuredSerializer<GgetInspectionHistoryData_getInspectionHistory> {
  @override
  final Iterable<Type> types = const [
    GgetInspectionHistoryData_getInspectionHistory,
    _$GgetInspectionHistoryData_getInspectionHistory
  ];
  @override
  final String wireName = 'GgetInspectionHistoryData_getInspectionHistory';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GgetInspectionHistoryData_getInspectionHistory object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.status;
    if (value != null) {
      result
        ..add('status')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.errorMessage;
    if (value != null) {
      result
        ..add('errorMessage')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.results;
    if (value != null) {
      result
        ..add('results')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(BuiltList, const [
              const FullType.nullable(
                  GgetInspectionHistoryData_getInspectionHistory_results)
            ])));
    }
    return result;
  }

  @override
  GgetInspectionHistoryData_getInspectionHistory deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GgetInspectionHistoryData_getInspectionHistoryBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'status':
          result.status = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'errorMessage':
          result.errorMessage = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'results':
          result.results.replace(serializers.deserialize(value,
              specifiedType: const FullType(BuiltList, const [
                const FullType.nullable(
                    GgetInspectionHistoryData_getInspectionHistory_results)
              ]))! as BuiltList<Object?>);
          break;
      }
    }

    return result.build();
  }
}

class _$GgetInspectionHistoryData_getInspectionHistory_resultsSerializer
    implements
        StructuredSerializer<
            GgetInspectionHistoryData_getInspectionHistory_results> {
  @override
  final Iterable<Type> types = const [
    GgetInspectionHistoryData_getInspectionHistory_results,
    _$GgetInspectionHistoryData_getInspectionHistory_results
  ];
  @override
  final String wireName =
      'GgetInspectionHistoryData_getInspectionHistory_results';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GgetInspectionHistoryData_getInspectionHistory_results object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.id;
    if (value != null) {
      result
        ..add('id')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.reservationId;
    if (value != null) {
      result
        ..add('reservationId')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.inspectionId;
    if (value != null) {
      result
        ..add('inspectionId')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.inspectionType;
    if (value != null) {
      result
        ..add('inspectionType')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.disputeId;
    if (value != null) {
      result
        ..add('disputeId')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.action;
    if (value != null) {
      result
        ..add('action')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.actorId;
    if (value != null) {
      result
        ..add('actorId')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.actorName;
    if (value != null) {
      result
        ..add('actorName')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.actorRole;
    if (value != null) {
      result
        ..add('actorRole')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.comment;
    if (value != null) {
      result
        ..add('comment')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.version;
    if (value != null) {
      result
        ..add('version')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.createdAt;
    if (value != null) {
      result
        ..add('createdAt')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.changes;
    if (value != null) {
      result
        ..add('changes')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(BuiltList, const [
              const FullType.nullable(
                  GgetInspectionHistoryData_getInspectionHistory_results_changes)
            ])));
    }
    return result;
  }

  @override
  GgetInspectionHistoryData_getInspectionHistory_results deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GgetInspectionHistoryData_getInspectionHistory_resultsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'id':
          result.id = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'reservationId':
          result.reservationId = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'inspectionId':
          result.inspectionId = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'inspectionType':
          result.inspectionType = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'disputeId':
          result.disputeId = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'action':
          result.action = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'actorId':
          result.actorId = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'actorName':
          result.actorName = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'actorRole':
          result.actorRole = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'comment':
          result.comment = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'version':
          result.version = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'createdAt':
          result.createdAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'changes':
          result.changes.replace(serializers.deserialize(value,
              specifiedType: const FullType(BuiltList, const [
                const FullType.nullable(
                    GgetInspectionHistoryData_getInspectionHistory_results_changes)
              ]))! as BuiltList<Object?>);
          break;
      }
    }

    return result.build();
  }
}

class _$GgetInspectionHistoryData_getInspectionHistory_results_changesSerializer
    implements
        StructuredSerializer<
            GgetInspectionHistoryData_getInspectionHistory_results_changes> {
  @override
  final Iterable<Type> types = const [
    GgetInspectionHistoryData_getInspectionHistory_results_changes,
    _$GgetInspectionHistoryData_getInspectionHistory_results_changes
  ];
  @override
  final String wireName =
      'GgetInspectionHistoryData_getInspectionHistory_results_changes';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GgetInspectionHistoryData_getInspectionHistory_results_changes object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.field;
    if (value != null) {
      result
        ..add('field')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.oldValue;
    if (value != null) {
      result
        ..add('oldValue')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.newValue;
    if (value != null) {
      result
        ..add('newValue')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GgetInspectionHistoryData_getInspectionHistory_results_changes deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result =
        new GgetInspectionHistoryData_getInspectionHistory_results_changesBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'field':
          result.field = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'oldValue':
          result.oldValue = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'newValue':
          result.newValue = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$GgetInspectionHistoryData extends GgetInspectionHistoryData {
  @override
  final String G__typename;
  @override
  final GgetInspectionHistoryData_getInspectionHistory? getInspectionHistory;

  factory _$GgetInspectionHistoryData(
          [void Function(GgetInspectionHistoryDataBuilder)? updates]) =>
      (new GgetInspectionHistoryDataBuilder()..update(updates))._build();

  _$GgetInspectionHistoryData._(
      {required this.G__typename, this.getInspectionHistory})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename, r'GgetInspectionHistoryData', 'G__typename');
  }

  @override
  GgetInspectionHistoryData rebuild(
          void Function(GgetInspectionHistoryDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetInspectionHistoryDataBuilder toBuilder() =>
      new GgetInspectionHistoryDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetInspectionHistoryData &&
        G__typename == other.G__typename &&
        getInspectionHistory == other.getInspectionHistory;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, getInspectionHistory.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GgetInspectionHistoryData')
          ..add('G__typename', G__typename)
          ..add('getInspectionHistory', getInspectionHistory))
        .toString();
  }
}

class GgetInspectionHistoryDataBuilder
    implements
        Builder<GgetInspectionHistoryData, GgetInspectionHistoryDataBuilder> {
  _$GgetInspectionHistoryData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  GgetInspectionHistoryData_getInspectionHistoryBuilder? _getInspectionHistory;
  GgetInspectionHistoryData_getInspectionHistoryBuilder
      get getInspectionHistory => _$this._getInspectionHistory ??=
          new GgetInspectionHistoryData_getInspectionHistoryBuilder();
  set getInspectionHistory(
          GgetInspectionHistoryData_getInspectionHistoryBuilder?
              getInspectionHistory) =>
      _$this._getInspectionHistory = getInspectionHistory;

  GgetInspectionHistoryDataBuilder() {
    GgetInspectionHistoryData._initializeBuilder(this);
  }

  GgetInspectionHistoryDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _getInspectionHistory = $v.getInspectionHistory?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GgetInspectionHistoryData other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetInspectionHistoryData;
  }

  @override
  void update(void Function(GgetInspectionHistoryDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetInspectionHistoryData build() => _build();

  _$GgetInspectionHistoryData _build() {
    _$GgetInspectionHistoryData _$result;
    try {
      _$result = _$v ??
          new _$GgetInspectionHistoryData._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename, r'GgetInspectionHistoryData', 'G__typename'),
              getInspectionHistory: _getInspectionHistory?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'getInspectionHistory';
        _getInspectionHistory?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GgetInspectionHistoryData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GgetInspectionHistoryData_getInspectionHistory
    extends GgetInspectionHistoryData_getInspectionHistory {
  @override
  final String G__typename;
  @override
  final int? status;
  @override
  final String? errorMessage;
  @override
  final BuiltList<GgetInspectionHistoryData_getInspectionHistory_results?>?
      results;

  factory _$GgetInspectionHistoryData_getInspectionHistory(
          [void Function(GgetInspectionHistoryData_getInspectionHistoryBuilder)?
              updates]) =>
      (new GgetInspectionHistoryData_getInspectionHistoryBuilder()
            ..update(updates))
          ._build();

  _$GgetInspectionHistoryData_getInspectionHistory._(
      {required this.G__typename, this.status, this.errorMessage, this.results})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(G__typename,
        r'GgetInspectionHistoryData_getInspectionHistory', 'G__typename');
  }

  @override
  GgetInspectionHistoryData_getInspectionHistory rebuild(
          void Function(GgetInspectionHistoryData_getInspectionHistoryBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetInspectionHistoryData_getInspectionHistoryBuilder toBuilder() =>
      new GgetInspectionHistoryData_getInspectionHistoryBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetInspectionHistoryData_getInspectionHistory &&
        G__typename == other.G__typename &&
        status == other.status &&
        errorMessage == other.errorMessage &&
        results == other.results;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, errorMessage.hashCode);
    _$hash = $jc(_$hash, results.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GgetInspectionHistoryData_getInspectionHistory')
          ..add('G__typename', G__typename)
          ..add('status', status)
          ..add('errorMessage', errorMessage)
          ..add('results', results))
        .toString();
  }
}

class GgetInspectionHistoryData_getInspectionHistoryBuilder
    implements
        Builder<GgetInspectionHistoryData_getInspectionHistory,
            GgetInspectionHistoryData_getInspectionHistoryBuilder> {
  _$GgetInspectionHistoryData_getInspectionHistory? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  int? _status;
  int? get status => _$this._status;
  set status(int? status) => _$this._status = status;

  String? _errorMessage;
  String? get errorMessage => _$this._errorMessage;
  set errorMessage(String? errorMessage) => _$this._errorMessage = errorMessage;

  ListBuilder<GgetInspectionHistoryData_getInspectionHistory_results?>?
      _results;
  ListBuilder<GgetInspectionHistoryData_getInspectionHistory_results?>
      get results => _$this._results ??= new ListBuilder<
          GgetInspectionHistoryData_getInspectionHistory_results?>();
  set results(
          ListBuilder<GgetInspectionHistoryData_getInspectionHistory_results?>?
              results) =>
      _$this._results = results;

  GgetInspectionHistoryData_getInspectionHistoryBuilder() {
    GgetInspectionHistoryData_getInspectionHistory._initializeBuilder(this);
  }

  GgetInspectionHistoryData_getInspectionHistoryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _status = $v.status;
      _errorMessage = $v.errorMessage;
      _results = $v.results?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GgetInspectionHistoryData_getInspectionHistory other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetInspectionHistoryData_getInspectionHistory;
  }

  @override
  void update(
      void Function(GgetInspectionHistoryData_getInspectionHistoryBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetInspectionHistoryData_getInspectionHistory build() => _build();

  _$GgetInspectionHistoryData_getInspectionHistory _build() {
    _$GgetInspectionHistoryData_getInspectionHistory _$result;
    try {
      _$result = _$v ??
          new _$GgetInspectionHistoryData_getInspectionHistory._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename,
                  r'GgetInspectionHistoryData_getInspectionHistory',
                  'G__typename'),
              status: status,
              errorMessage: errorMessage,
              results: _results?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'results';
        _results?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GgetInspectionHistoryData_getInspectionHistory',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GgetInspectionHistoryData_getInspectionHistory_results
    extends GgetInspectionHistoryData_getInspectionHistory_results {
  @override
  final String G__typename;
  @override
  final int? id;
  @override
  final int? reservationId;
  @override
  final int? inspectionId;
  @override
  final String? inspectionType;
  @override
  final int? disputeId;
  @override
  final String? action;
  @override
  final String? actorId;
  @override
  final String? actorName;
  @override
  final String? actorRole;
  @override
  final String? comment;
  @override
  final int? version;
  @override
  final String? createdAt;
  @override
  final BuiltList<
      GgetInspectionHistoryData_getInspectionHistory_results_changes?>? changes;

  factory _$GgetInspectionHistoryData_getInspectionHistory_results(
          [void Function(
                  GgetInspectionHistoryData_getInspectionHistory_resultsBuilder)?
              updates]) =>
      (new GgetInspectionHistoryData_getInspectionHistory_resultsBuilder()
            ..update(updates))
          ._build();

  _$GgetInspectionHistoryData_getInspectionHistory_results._(
      {required this.G__typename,
      this.id,
      this.reservationId,
      this.inspectionId,
      this.inspectionType,
      this.disputeId,
      this.action,
      this.actorId,
      this.actorName,
      this.actorRole,
      this.comment,
      this.version,
      this.createdAt,
      this.changes})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename,
        r'GgetInspectionHistoryData_getInspectionHistory_results',
        'G__typename');
  }

  @override
  GgetInspectionHistoryData_getInspectionHistory_results rebuild(
          void Function(
                  GgetInspectionHistoryData_getInspectionHistory_resultsBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetInspectionHistoryData_getInspectionHistory_resultsBuilder toBuilder() =>
      new GgetInspectionHistoryData_getInspectionHistory_resultsBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetInspectionHistoryData_getInspectionHistory_results &&
        G__typename == other.G__typename &&
        id == other.id &&
        reservationId == other.reservationId &&
        inspectionId == other.inspectionId &&
        inspectionType == other.inspectionType &&
        disputeId == other.disputeId &&
        action == other.action &&
        actorId == other.actorId &&
        actorName == other.actorName &&
        actorRole == other.actorRole &&
        comment == other.comment &&
        version == other.version &&
        createdAt == other.createdAt &&
        changes == other.changes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, reservationId.hashCode);
    _$hash = $jc(_$hash, inspectionId.hashCode);
    _$hash = $jc(_$hash, inspectionType.hashCode);
    _$hash = $jc(_$hash, disputeId.hashCode);
    _$hash = $jc(_$hash, action.hashCode);
    _$hash = $jc(_$hash, actorId.hashCode);
    _$hash = $jc(_$hash, actorName.hashCode);
    _$hash = $jc(_$hash, actorRole.hashCode);
    _$hash = $jc(_$hash, comment.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, changes.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GgetInspectionHistoryData_getInspectionHistory_results')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('reservationId', reservationId)
          ..add('inspectionId', inspectionId)
          ..add('inspectionType', inspectionType)
          ..add('disputeId', disputeId)
          ..add('action', action)
          ..add('actorId', actorId)
          ..add('actorName', actorName)
          ..add('actorRole', actorRole)
          ..add('comment', comment)
          ..add('version', version)
          ..add('createdAt', createdAt)
          ..add('changes', changes))
        .toString();
  }
}

class GgetInspectionHistoryData_getInspectionHistory_resultsBuilder
    implements
        Builder<GgetInspectionHistoryData_getInspectionHistory_results,
            GgetInspectionHistoryData_getInspectionHistory_resultsBuilder> {
  _$GgetInspectionHistoryData_getInspectionHistory_results? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  int? _reservationId;
  int? get reservationId => _$this._reservationId;
  set reservationId(int? reservationId) =>
      _$this._reservationId = reservationId;

  int? _inspectionId;
  int? get inspectionId => _$this._inspectionId;
  set inspectionId(int? inspectionId) => _$this._inspectionId = inspectionId;

  String? _inspectionType;
  String? get inspectionType => _$this._inspectionType;
  set inspectionType(String? inspectionType) =>
      _$this._inspectionType = inspectionType;

  int? _disputeId;
  int? get disputeId => _$this._disputeId;
  set disputeId(int? disputeId) => _$this._disputeId = disputeId;

  String? _action;
  String? get action => _$this._action;
  set action(String? action) => _$this._action = action;

  String? _actorId;
  String? get actorId => _$this._actorId;
  set actorId(String? actorId) => _$this._actorId = actorId;

  String? _actorName;
  String? get actorName => _$this._actorName;
  set actorName(String? actorName) => _$this._actorName = actorName;

  String? _actorRole;
  String? get actorRole => _$this._actorRole;
  set actorRole(String? actorRole) => _$this._actorRole = actorRole;

  String? _comment;
  String? get comment => _$this._comment;
  set comment(String? comment) => _$this._comment = comment;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  ListBuilder<GgetInspectionHistoryData_getInspectionHistory_results_changes?>?
      _changes;
  ListBuilder<GgetInspectionHistoryData_getInspectionHistory_results_changes?>
      get changes => _$this._changes ??= new ListBuilder<
          GgetInspectionHistoryData_getInspectionHistory_results_changes?>();
  set changes(
          ListBuilder<
                  GgetInspectionHistoryData_getInspectionHistory_results_changes?>?
              changes) =>
      _$this._changes = changes;

  GgetInspectionHistoryData_getInspectionHistory_resultsBuilder() {
    GgetInspectionHistoryData_getInspectionHistory_results._initializeBuilder(
        this);
  }

  GgetInspectionHistoryData_getInspectionHistory_resultsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _reservationId = $v.reservationId;
      _inspectionId = $v.inspectionId;
      _inspectionType = $v.inspectionType;
      _disputeId = $v.disputeId;
      _action = $v.action;
      _actorId = $v.actorId;
      _actorName = $v.actorName;
      _actorRole = $v.actorRole;
      _comment = $v.comment;
      _version = $v.version;
      _createdAt = $v.createdAt;
      _changes = $v.changes?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GgetInspectionHistoryData_getInspectionHistory_results other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetInspectionHistoryData_getInspectionHistory_results;
  }

  @override
  void update(
      void Function(
              GgetInspectionHistoryData_getInspectionHistory_resultsBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetInspectionHistoryData_getInspectionHistory_results build() => _build();

  _$GgetInspectionHistoryData_getInspectionHistory_results _build() {
    _$GgetInspectionHistoryData_getInspectionHistory_results _$result;
    try {
      _$result = _$v ??
          new _$GgetInspectionHistoryData_getInspectionHistory_results._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                  G__typename,
                  r'GgetInspectionHistoryData_getInspectionHistory_results',
                  'G__typename'),
              id: id,
              reservationId: reservationId,
              inspectionId: inspectionId,
              inspectionType: inspectionType,
              disputeId: disputeId,
              action: action,
              actorId: actorId,
              actorName: actorName,
              actorRole: actorRole,
              comment: comment,
              version: version,
              createdAt: createdAt,
              changes: _changes?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'changes';
        _changes?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GgetInspectionHistoryData_getInspectionHistory_results',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GgetInspectionHistoryData_getInspectionHistory_results_changes
    extends GgetInspectionHistoryData_getInspectionHistory_results_changes {
  @override
  final String G__typename;
  @override
  final String? field;
  @override
  final String? oldValue;
  @override
  final String? newValue;

  factory _$GgetInspectionHistoryData_getInspectionHistory_results_changes(
          [void Function(
                  GgetInspectionHistoryData_getInspectionHistory_results_changesBuilder)?
              updates]) =>
      (new GgetInspectionHistoryData_getInspectionHistory_results_changesBuilder()
            ..update(updates))
          ._build();

  _$GgetInspectionHistoryData_getInspectionHistory_results_changes._(
      {required this.G__typename, this.field, this.oldValue, this.newValue})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        G__typename,
        r'GgetInspectionHistoryData_getInspectionHistory_results_changes',
        'G__typename');
  }

  @override
  GgetInspectionHistoryData_getInspectionHistory_results_changes rebuild(
          void Function(
                  GgetInspectionHistoryData_getInspectionHistory_results_changesBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetInspectionHistoryData_getInspectionHistory_results_changesBuilder
      toBuilder() =>
          new GgetInspectionHistoryData_getInspectionHistory_results_changesBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GgetInspectionHistoryData_getInspectionHistory_results_changes &&
        G__typename == other.G__typename &&
        field == other.field &&
        oldValue == other.oldValue &&
        newValue == other.newValue;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, field.hashCode);
    _$hash = $jc(_$hash, oldValue.hashCode);
    _$hash = $jc(_$hash, newValue.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GgetInspectionHistoryData_getInspectionHistory_results_changes')
          ..add('G__typename', G__typename)
          ..add('field', field)
          ..add('oldValue', oldValue)
          ..add('newValue', newValue))
        .toString();
  }
}

class GgetInspectionHistoryData_getInspectionHistory_results_changesBuilder
    implements
        Builder<GgetInspectionHistoryData_getInspectionHistory_results_changes,
            GgetInspectionHistoryData_getInspectionHistory_results_changesBuilder> {
  _$GgetInspectionHistoryData_getInspectionHistory_results_changes? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _field;
  String? get field => _$this._field;
  set field(String? field) => _$this._field = field;

  String? _oldValue;
  String? get oldValue => _$this._oldValue;
  set oldValue(String? oldValue) => _$this._oldValue = oldValue;

  String? _newValue;
  String? get newValue => _$this._newValue;
  set newValue(String? newValue) => _$this._newValue = newValue;

  GgetInspectionHistoryData_getInspectionHistory_results_changesBuilder() {
    GgetInspectionHistoryData_getInspectionHistory_results_changes
        ._initializeBuilder(this);
  }

  GgetInspectionHistoryData_getInspectionHistory_results_changesBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _field = $v.field;
      _oldValue = $v.oldValue;
      _newValue = $v.newValue;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      GgetInspectionHistoryData_getInspectionHistory_results_changes other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$GgetInspectionHistoryData_getInspectionHistory_results_changes;
  }

  @override
  void update(
      void Function(
              GgetInspectionHistoryData_getInspectionHistory_results_changesBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetInspectionHistoryData_getInspectionHistory_results_changes build() =>
      _build();

  _$GgetInspectionHistoryData_getInspectionHistory_results_changes _build() {
    final _$result = _$v ??
        new _$GgetInspectionHistoryData_getInspectionHistory_results_changes._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename,
                r'GgetInspectionHistoryData_getInspectionHistory_results_changes',
                'G__typename'),
            field: field,
            oldValue: oldValue,
            newValue: newValue);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
