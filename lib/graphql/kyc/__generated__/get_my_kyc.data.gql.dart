// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'get_my_kyc.data.gql.g.dart';

abstract class GgetMyKycData
    implements Built<GgetMyKycData, GgetMyKycDataBuilder> {
  GgetMyKycData._();

  factory GgetMyKycData([void Function(GgetMyKycDataBuilder b) updates]) =
      _$GgetMyKycData;

  static void _initializeBuilder(GgetMyKycDataBuilder b) =>
      b..G__typename = 'Query';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GgetMyKycData_getMyKyc? get getMyKyc;
  static Serializer<GgetMyKycData> get serializer => _$ggetMyKycDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetMyKycData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetMyKycData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetMyKycData.serializer,
        json,
      );
}

abstract class GgetMyKycData_getMyKyc
    implements Built<GgetMyKycData_getMyKyc, GgetMyKycData_getMyKycBuilder> {
  GgetMyKycData_getMyKyc._();

  factory GgetMyKycData_getMyKyc(
          [void Function(GgetMyKycData_getMyKycBuilder b) updates]) =
      _$GgetMyKycData_getMyKyc;

  static void _initializeBuilder(GgetMyKycData_getMyKycBuilder b) =>
      b..G__typename = 'KycResult';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String? get status;
  String? get errorCode;
  String? get errorMessage;
  String? get audience;
  String? get countryCode;
  GgetMyKycData_getMyKyc_state? get state;
  BuiltList<GgetMyKycData_getMyKyc_requirements?>? get requirements;
  BuiltList<GgetMyKycData_getMyKyc_documents?>? get documents;
  GgetMyKycData_getMyKyc_profile? get profile;
  static Serializer<GgetMyKycData_getMyKyc> get serializer =>
      _$ggetMyKycDataGetMyKycSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetMyKycData_getMyKyc.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetMyKycData_getMyKyc? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetMyKycData_getMyKyc.serializer,
        json,
      );
}

abstract class GgetMyKycData_getMyKyc_state
    implements
        Built<GgetMyKycData_getMyKyc_state,
            GgetMyKycData_getMyKyc_stateBuilder> {
  GgetMyKycData_getMyKyc_state._();

  factory GgetMyKycData_getMyKyc_state(
          [void Function(GgetMyKycData_getMyKyc_stateBuilder b) updates]) =
      _$GgetMyKycData_getMyKyc_state;

  static void _initializeBuilder(GgetMyKycData_getMyKyc_stateBuilder b) =>
      b..G__typename = 'KycState';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String? get state;
  BuiltList<String?>? get missingTypeCodes;
  static Serializer<GgetMyKycData_getMyKyc_state> get serializer =>
      _$ggetMyKycDataGetMyKycStateSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetMyKycData_getMyKyc_state.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetMyKycData_getMyKyc_state? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetMyKycData_getMyKyc_state.serializer,
        json,
      );
}

abstract class GgetMyKycData_getMyKyc_requirements
    implements
        Built<GgetMyKycData_getMyKyc_requirements,
            GgetMyKycData_getMyKyc_requirementsBuilder> {
  GgetMyKycData_getMyKyc_requirements._();

  factory GgetMyKycData_getMyKyc_requirements(
      [void Function(GgetMyKycData_getMyKyc_requirementsBuilder b)
          updates]) = _$GgetMyKycData_getMyKyc_requirements;

  static void _initializeBuilder(
          GgetMyKycData_getMyKyc_requirementsBuilder b) =>
      b..G__typename = 'KycRequirement';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  int? get documentTypeId;
  String? get typeCode;
  String? get requirement;
  String? get expiryMode;
  String? get expiryEffect;
  bool? get requested;
  String? get displayStatus;
  GgetMyKycData_getMyKyc_requirements_document? get document;
  GgetMyKycData_getMyKyc_requirements_replacement? get replacement;
  static Serializer<GgetMyKycData_getMyKyc_requirements> get serializer =>
      _$ggetMyKycDataGetMyKycRequirementsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetMyKycData_getMyKyc_requirements.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetMyKycData_getMyKyc_requirements? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetMyKycData_getMyKyc_requirements.serializer,
        json,
      );
}

abstract class GgetMyKycData_getMyKyc_requirements_document
    implements
        Built<GgetMyKycData_getMyKyc_requirements_document,
            GgetMyKycData_getMyKyc_requirements_documentBuilder> {
  GgetMyKycData_getMyKyc_requirements_document._();

  factory GgetMyKycData_getMyKyc_requirements_document(
      [void Function(GgetMyKycData_getMyKyc_requirements_documentBuilder b)
          updates]) = _$GgetMyKycData_getMyKyc_requirements_document;

  static void _initializeBuilder(
          GgetMyKycData_getMyKyc_requirements_documentBuilder b) =>
      b..G__typename = 'KycDocument';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  int? get id;
  String? get typeCode;
  String? get customLabel;
  String? get fileType;
  String? get expiresAt;
  String? get status;
  String? get effectiveStatus;
  int? get daysLeft;
  String? get rejectionReasonCode;
  String? get rejectionComment;
  String? get reviewedAt;
  String? get createdAt;
  int? get replacesDocumentId;
  String? get documentNumber;
  String? get birthDate;
  bool? get needsNumber;
  bool? get needsBirthDate;
  static Serializer<GgetMyKycData_getMyKyc_requirements_document>
      get serializer => _$ggetMyKycDataGetMyKycRequirementsDocumentSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetMyKycData_getMyKyc_requirements_document.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetMyKycData_getMyKyc_requirements_document? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetMyKycData_getMyKyc_requirements_document.serializer,
        json,
      );
}

abstract class GgetMyKycData_getMyKyc_requirements_replacement
    implements
        Built<GgetMyKycData_getMyKyc_requirements_replacement,
            GgetMyKycData_getMyKyc_requirements_replacementBuilder> {
  GgetMyKycData_getMyKyc_requirements_replacement._();

  factory GgetMyKycData_getMyKyc_requirements_replacement(
      [void Function(GgetMyKycData_getMyKyc_requirements_replacementBuilder b)
          updates]) = _$GgetMyKycData_getMyKyc_requirements_replacement;

  static void _initializeBuilder(
          GgetMyKycData_getMyKyc_requirements_replacementBuilder b) =>
      b..G__typename = 'KycDocument';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  int? get id;
  String? get status;
  String? get effectiveStatus;
  String? get rejectionReasonCode;
  String? get rejectionComment;
  String? get createdAt;
  static Serializer<GgetMyKycData_getMyKyc_requirements_replacement>
      get serializer =>
          _$ggetMyKycDataGetMyKycRequirementsReplacementSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetMyKycData_getMyKyc_requirements_replacement.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetMyKycData_getMyKyc_requirements_replacement? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetMyKycData_getMyKyc_requirements_replacement.serializer,
        json,
      );
}

abstract class GgetMyKycData_getMyKyc_documents
    implements
        Built<GgetMyKycData_getMyKyc_documents,
            GgetMyKycData_getMyKyc_documentsBuilder> {
  GgetMyKycData_getMyKyc_documents._();

  factory GgetMyKycData_getMyKyc_documents(
          [void Function(GgetMyKycData_getMyKyc_documentsBuilder b) updates]) =
      _$GgetMyKycData_getMyKyc_documents;

  static void _initializeBuilder(GgetMyKycData_getMyKyc_documentsBuilder b) =>
      b..G__typename = 'KycDocument';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  int? get id;
  String? get typeCode;
  String? get customLabel;
  String? get status;
  String? get effectiveStatus;
  String? get expiresAt;
  static Serializer<GgetMyKycData_getMyKyc_documents> get serializer =>
      _$ggetMyKycDataGetMyKycDocumentsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetMyKycData_getMyKyc_documents.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetMyKycData_getMyKyc_documents? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetMyKycData_getMyKyc_documents.serializer,
        json,
      );
}

abstract class GgetMyKycData_getMyKyc_profile
    implements
        Built<GgetMyKycData_getMyKyc_profile,
            GgetMyKycData_getMyKyc_profileBuilder> {
  GgetMyKycData_getMyKyc_profile._();

  factory GgetMyKycData_getMyKyc_profile(
          [void Function(GgetMyKycData_getMyKyc_profileBuilder b) updates]) =
      _$GgetMyKycData_getMyKyc_profile;

  static void _initializeBuilder(GgetMyKycData_getMyKyc_profileBuilder b) =>
      b..G__typename = 'KycProfile';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String? get accountType;
  String? get operatingCountry;
  String? get companyName;
  String? get registrationCountry;
  String? get registrationNumber;
  String? get legalRepName;
  String? get legalRepRole;
  String? get legalRepPhone;
  String? get legalRepEmail;
  String? get headquartersAddress;
  String? get certifiedAt;
  static Serializer<GgetMyKycData_getMyKyc_profile> get serializer =>
      _$ggetMyKycDataGetMyKycProfileSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetMyKycData_getMyKyc_profile.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetMyKycData_getMyKyc_profile? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetMyKycData_getMyKyc_profile.serializer,
        json,
      );
}
