// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'replace_document.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GreplaceDocumentVars> _$greplaceDocumentVarsSerializer =
    new _$GreplaceDocumentVarsSerializer();

class _$GreplaceDocumentVarsSerializer
    implements StructuredSerializer<GreplaceDocumentVars> {
  @override
  final Iterable<Type> types = const [
    GreplaceDocumentVars,
    _$GreplaceDocumentVars
  ];
  @override
  final String wireName = 'GreplaceDocumentVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GreplaceDocumentVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'documentId',
      serializers.serialize(object.documentId,
          specifiedType: const FullType(int)),
      'fileName',
      serializers.serialize(object.fileName,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.expiresAt;
    if (value != null) {
      result
        ..add('expiresAt')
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
  GreplaceDocumentVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GreplaceDocumentVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'documentId':
          result.documentId = serializers.deserialize(value,
              specifiedType: const FullType(int))! as int;
          break;
        case 'fileName':
          result.fileName = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'expiresAt':
          result.expiresAt = serializers.deserialize(value,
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

class _$GreplaceDocumentVars extends GreplaceDocumentVars {
  @override
  final int documentId;
  @override
  final String fileName;
  @override
  final String? expiresAt;
  @override
  final String? documentNumber;
  @override
  final String? birthDate;

  factory _$GreplaceDocumentVars(
          [void Function(GreplaceDocumentVarsBuilder)? updates]) =>
      (new GreplaceDocumentVarsBuilder()..update(updates))._build();

  _$GreplaceDocumentVars._(
      {required this.documentId,
      required this.fileName,
      this.expiresAt,
      this.documentNumber,
      this.birthDate})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        documentId, r'GreplaceDocumentVars', 'documentId');
    BuiltValueNullFieldError.checkNotNull(
        fileName, r'GreplaceDocumentVars', 'fileName');
  }

  @override
  GreplaceDocumentVars rebuild(
          void Function(GreplaceDocumentVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GreplaceDocumentVarsBuilder toBuilder() =>
      new GreplaceDocumentVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GreplaceDocumentVars &&
        documentId == other.documentId &&
        fileName == other.fileName &&
        expiresAt == other.expiresAt &&
        documentNumber == other.documentNumber &&
        birthDate == other.birthDate;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, documentId.hashCode);
    _$hash = $jc(_$hash, fileName.hashCode);
    _$hash = $jc(_$hash, expiresAt.hashCode);
    _$hash = $jc(_$hash, documentNumber.hashCode);
    _$hash = $jc(_$hash, birthDate.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GreplaceDocumentVars')
          ..add('documentId', documentId)
          ..add('fileName', fileName)
          ..add('expiresAt', expiresAt)
          ..add('documentNumber', documentNumber)
          ..add('birthDate', birthDate))
        .toString();
  }
}

class GreplaceDocumentVarsBuilder
    implements Builder<GreplaceDocumentVars, GreplaceDocumentVarsBuilder> {
  _$GreplaceDocumentVars? _$v;

  int? _documentId;
  int? get documentId => _$this._documentId;
  set documentId(int? documentId) => _$this._documentId = documentId;

  String? _fileName;
  String? get fileName => _$this._fileName;
  set fileName(String? fileName) => _$this._fileName = fileName;

  String? _expiresAt;
  String? get expiresAt => _$this._expiresAt;
  set expiresAt(String? expiresAt) => _$this._expiresAt = expiresAt;

  String? _documentNumber;
  String? get documentNumber => _$this._documentNumber;
  set documentNumber(String? documentNumber) =>
      _$this._documentNumber = documentNumber;

  String? _birthDate;
  String? get birthDate => _$this._birthDate;
  set birthDate(String? birthDate) => _$this._birthDate = birthDate;

  GreplaceDocumentVarsBuilder();

  GreplaceDocumentVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _documentId = $v.documentId;
      _fileName = $v.fileName;
      _expiresAt = $v.expiresAt;
      _documentNumber = $v.documentNumber;
      _birthDate = $v.birthDate;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GreplaceDocumentVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GreplaceDocumentVars;
  }

  @override
  void update(void Function(GreplaceDocumentVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GreplaceDocumentVars build() => _build();

  _$GreplaceDocumentVars _build() {
    final _$result = _$v ??
        new _$GreplaceDocumentVars._(
            documentId: BuiltValueNullFieldError.checkNotNull(
                documentId, r'GreplaceDocumentVars', 'documentId'),
            fileName: BuiltValueNullFieldError.checkNotNull(
                fileName, r'GreplaceDocumentVars', 'fileName'),
            expiresAt: expiresAt,
            documentNumber: documentNumber,
            birthDate: birthDate);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
