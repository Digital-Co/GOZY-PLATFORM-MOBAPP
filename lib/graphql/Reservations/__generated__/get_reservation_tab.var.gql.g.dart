// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_reservation_tab.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GgetReservationTabVars> _$ggetReservationTabVarsSerializer =
    new _$GgetReservationTabVarsSerializer();

class _$GgetReservationTabVarsSerializer
    implements StructuredSerializer<GgetReservationTabVars> {
  @override
  final Iterable<Type> types = const [
    GgetReservationTabVars,
    _$GgetReservationTabVars
  ];
  @override
  final String wireName = 'GgetReservationTabVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GgetReservationTabVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[];
    Object? value;
    value = object.userType;
    if (value != null) {
      result
        ..add('userType')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.tab;
    if (value != null) {
      result
        ..add('tab')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.currentPage;
    if (value != null) {
      result
        ..add('currentPage')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.pageSize;
    if (value != null) {
      result
        ..add('pageSize')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.listId;
    if (value != null) {
      result
        ..add('listId')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.startDate;
    if (value != null) {
      result
        ..add('startDate')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.endDate;
    if (value != null) {
      result
        ..add('endDate')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.orderBy;
    if (value != null) {
      result
        ..add('orderBy')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.searchKey;
    if (value != null) {
      result
        ..add('searchKey')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GgetReservationTabVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GgetReservationTabVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'userType':
          result.userType = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'tab':
          result.tab = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'currentPage':
          result.currentPage = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'pageSize':
          result.pageSize = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'listId':
          result.listId = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'startDate':
          result.startDate = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'endDate':
          result.endDate = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'orderBy':
          result.orderBy = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'searchKey':
          result.searchKey = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$GgetReservationTabVars extends GgetReservationTabVars {
  @override
  final String? userType;
  @override
  final String? tab;
  @override
  final int? currentPage;
  @override
  final int? pageSize;
  @override
  final int? listId;
  @override
  final String? startDate;
  @override
  final String? endDate;
  @override
  final String? orderBy;
  @override
  final String? searchKey;

  factory _$GgetReservationTabVars(
          [void Function(GgetReservationTabVarsBuilder)? updates]) =>
      (new GgetReservationTabVarsBuilder()..update(updates))._build();

  _$GgetReservationTabVars._(
      {this.userType,
      this.tab,
      this.currentPage,
      this.pageSize,
      this.listId,
      this.startDate,
      this.endDate,
      this.orderBy,
      this.searchKey})
      : super._();

  @override
  GgetReservationTabVars rebuild(
          void Function(GgetReservationTabVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetReservationTabVarsBuilder toBuilder() =>
      new GgetReservationTabVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetReservationTabVars &&
        userType == other.userType &&
        tab == other.tab &&
        currentPage == other.currentPage &&
        pageSize == other.pageSize &&
        listId == other.listId &&
        startDate == other.startDate &&
        endDate == other.endDate &&
        orderBy == other.orderBy &&
        searchKey == other.searchKey;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, userType.hashCode);
    _$hash = $jc(_$hash, tab.hashCode);
    _$hash = $jc(_$hash, currentPage.hashCode);
    _$hash = $jc(_$hash, pageSize.hashCode);
    _$hash = $jc(_$hash, listId.hashCode);
    _$hash = $jc(_$hash, startDate.hashCode);
    _$hash = $jc(_$hash, endDate.hashCode);
    _$hash = $jc(_$hash, orderBy.hashCode);
    _$hash = $jc(_$hash, searchKey.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GgetReservationTabVars')
          ..add('userType', userType)
          ..add('tab', tab)
          ..add('currentPage', currentPage)
          ..add('pageSize', pageSize)
          ..add('listId', listId)
          ..add('startDate', startDate)
          ..add('endDate', endDate)
          ..add('orderBy', orderBy)
          ..add('searchKey', searchKey))
        .toString();
  }
}

class GgetReservationTabVarsBuilder
    implements Builder<GgetReservationTabVars, GgetReservationTabVarsBuilder> {
  _$GgetReservationTabVars? _$v;

  String? _userType;
  String? get userType => _$this._userType;
  set userType(String? userType) => _$this._userType = userType;

  String? _tab;
  String? get tab => _$this._tab;
  set tab(String? tab) => _$this._tab = tab;

  int? _currentPage;
  int? get currentPage => _$this._currentPage;
  set currentPage(int? currentPage) => _$this._currentPage = currentPage;

  int? _pageSize;
  int? get pageSize => _$this._pageSize;
  set pageSize(int? pageSize) => _$this._pageSize = pageSize;

  int? _listId;
  int? get listId => _$this._listId;
  set listId(int? listId) => _$this._listId = listId;

  String? _startDate;
  String? get startDate => _$this._startDate;
  set startDate(String? startDate) => _$this._startDate = startDate;

  String? _endDate;
  String? get endDate => _$this._endDate;
  set endDate(String? endDate) => _$this._endDate = endDate;

  String? _orderBy;
  String? get orderBy => _$this._orderBy;
  set orderBy(String? orderBy) => _$this._orderBy = orderBy;

  String? _searchKey;
  String? get searchKey => _$this._searchKey;
  set searchKey(String? searchKey) => _$this._searchKey = searchKey;

  GgetReservationTabVarsBuilder();

  GgetReservationTabVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _userType = $v.userType;
      _tab = $v.tab;
      _currentPage = $v.currentPage;
      _pageSize = $v.pageSize;
      _listId = $v.listId;
      _startDate = $v.startDate;
      _endDate = $v.endDate;
      _orderBy = $v.orderBy;
      _searchKey = $v.searchKey;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GgetReservationTabVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetReservationTabVars;
  }

  @override
  void update(void Function(GgetReservationTabVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetReservationTabVars build() => _build();

  _$GgetReservationTabVars _build() {
    final _$result = _$v ??
        new _$GgetReservationTabVars._(
            userType: userType,
            tab: tab,
            currentPage: currentPage,
            pageSize: pageSize,
            listId: listId,
            startDate: startDate,
            endDate: endDate,
            orderBy: orderBy,
            searchKey: searchKey);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
