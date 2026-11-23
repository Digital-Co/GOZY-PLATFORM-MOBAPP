// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_document.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GsubmitDocumentVars> _$gsubmitDocumentVarsSerializer =
    new _$GsubmitDocumentVarsSerializer();

class _$GsubmitDocumentVarsSerializer
    implements StructuredSerializer<GsubmitDocumentVars> {
  @override
  final Iterable<Type> types = const [
    GsubmitDocumentVars,
    _$GsubmitDocumentVars
  ];
  @override
  final String wireName = 'GsubmitDocumentVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GsubmitDocumentVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'typeCode',
      serializers.serialize(object.typeCode,
          specifiedType: const FullType(String)),
      'fileName',
      serializers.serialize(object.fileName,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.listId;
    if (value != null) {
      result
        ..add('listId')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.expiresAt;
    if (value != null) {
      result
        ..add('expiresAt')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.customLabel;
    if (value != null) {
      result
        ..add('customLabel')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.issuingCountry;
    if (value != null) {
      result
        ..add('issuingCountry')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.documentNumber;
    if (value != null) {
      result
        ..add('documentNumber')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.birthDate;
    if (value != null) {
      result
        ..add('birthDate')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GsubmitDocumentVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GsubmitDocumentVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'typeCode':
          result.typeCode = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'listId':
          result.listId = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'fileName':
          result.fileName = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'expiresAt':
          result.expiresAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'customLabel':
          result.customLabel = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'issuingCountry':
          result.issuingCountry = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'documentNumber':
          result.documentNumber = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'birthDate':
          result.birthDate = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$GsubmitDocumentVars extends GsubmitDocumentVars {
  @override
  final String typeCode;
  @override
  final int? listId;
  @override
  final String fileName;
  @override
  final String? expiresAt;
  @override
  final String? customLabel;
  @override
  final String? issuingCountry;
  @override
  final String? documentNumber;
  @override
  final String? birthDate;

  factory _$GsubmitDocumentVars(
          [void Function(GsubmitDocumentVarsBuilder)? updates]) =>
      (new GsubmitDocumentVarsBuilder()..update(updates))._build();

  _$GsubmitDocumentVars._(
      {required this.typeCode,
      this.listId,
      required this.fileName,
      this.expiresAt,
      this.customLabel,
      this.issuingCountry,
      this.documentNumber,
      this.birthDate})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        typeCode, r'GsubmitDocumentVars', 'typeCode');
    BuiltValueNullFieldError.checkNotNull(
        fileName, r'GsubmitDocumentVars', 'fileName');
  }

  @override
  GsubmitDocumentVars rebuild(
          void Function(GsubmitDocumentVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GsubmitDocumentVarsBuilder toBuilder() =>
      new GsubmitDocumentVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GsubmitDocumentVars &&
        typeCode == other.typeCode &&
        listId == other.listId &&
        fileName == other.fileName &&
        expiresAt == other.expiresAt &&
        customLabel == other.customLabel &&
        issuingCountry == other.issuingCountry &&
        documentNumber == other.documentNumber &&
        birthDate == other.birthDate;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, typeCode.hashCode);
    _$hash = $jc(_$hash, listId.hashCode);
    _$hash = $jc(_$hash, fileName.hashCode);
    _$hash = $jc(_$hash, expiresAt.hashCode);
    _$hash = $jc(_$hash, customLabel.hashCode);
    _$hash = $jc(_$hash, issuingCountry.hashCode);
    _$hash = $jc(_$hash, documentNumber.hashCode);
    _$hash = $jc(_$hash, birthDate.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GsubmitDocumentVars')
          ..add('typeCode', typeCode)
          ..add('listId', listId)
          ..add('fileName', fileName)
          ..add('expiresAt', expiresAt)
          ..add('customLabel', customLabel)
          ..add('issuingCountry', issuingCountry)
          ..add('documentNumber', documentNumber)
          ..add('birthDate', birthDate))
        .toString();
  }
}

class GsubmitDocumentVarsBuilder
    implements Builder<GsubmitDocumentVars, GsubmitDocumentVarsBuilder> {
  _$GsubmitDocumentVars? _$v;

  String? _typeCode;
  String? get typeCode => _$this._typeCode;
  set typeCode(String? typeCode) => _$this._typeCode = typeCode;

  int? _listId;
  int? get listId => _$this._listId;
  set listId(int? listId) => _$this._listId = listId;

  String? _fileName;
  String? get fileName => _$this._fileName;
  set fileName(String? fileName) => _$this._fileName = fileName;

  String? _expiresAt;
  String? get expiresAt => _$this._expiresAt;
  set expiresAt(String? expiresAt) => _$this._expiresAt = expiresAt;

  String? _customLabel;
  String? get customLabel => _$this._customLabel;
  set customLabel(String? customLabel) => _$this._customLabel = customLabel;

  String? _issuingCountry;
  String? get issuingCountry => _$this._issuingCountry;
  set issuingCountry(String? issuingCountry) =>
      _$this._issuingCountry = issuingCountry;

  String? _documentNumber;
  String? get documentNumber => _$this._documentNumber;
  set documentNumber(String? documentNumber) =>
      _$this._documentNumber = documentNumber;

  String? _birthDate;
  String? get birthDate => _$this._birthDate;
  set birthDate(String? birthDate) => _$this._birthDate = birthDate;

  GsubmitDocumentVarsBuilder();

  GsubmitDocumentVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _typeCode = $v.typeCode;
      _listId = $v.listId;
      _fileName = $v.fileName;
      _expiresAt = $v.expiresAt;
      _customLabel = $v.customLabel;
      _issuingCountry = $v.issuingCountry;
      _documentNumber = $v.documentNumber;
      _birthDate = $v.birthDate;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GsubmitDocumentVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GsubmitDocumentVars;
  }

  @override
  void update(void Function(GsubmitDocumentVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GsubmitDocumentVars build() => _build();

  _$GsubmitDocumentVars _build() {
    final _$result = _$v ??
        new _$GsubmitDocumentVars._(
            typeCode: BuiltValueNullFieldError.checkNotNull(
                typeCode, r'GsubmitDocumentVars', 'typeCode'),
            listId: listId,
            fileName: BuiltValueNullFieldError.checkNotNull(
                fileName, r'GsubmitDocumentVars', 'fileName'),
            expiresAt: expiresAt,
            customLabel: customLabel,
            issuingCountry: issuingCountry,
            documentNumber: documentNumber,
            birthDate: birthDate);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
