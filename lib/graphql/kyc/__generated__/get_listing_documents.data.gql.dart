// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gozy/graphql/__generated__/serializers.gql.dart' as _i1;

part 'get_listing_documents.data.gql.g.dart';

abstract class GgetListingDocumentsData
    implements
        Built<GgetListingDocumentsData, GgetListingDocumentsDataBuilder> {
  GgetListingDocumentsData._();

  factory GgetListingDocumentsData(
          [void Function(GgetListingDocumentsDataBuilder b) updates]) =
      _$GgetListingDocumentsData;

  static void _initializeBuilder(GgetListingDocumentsDataBuilder b) =>
      b..G__typename = 'Query';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GgetListingDocumentsData_getListingDocuments? get getListingDocuments;
  static Serializer<GgetListingDocumentsData> get serializer =>
      _$ggetListingDocumentsDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetListingDocumentsData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetListingDocumentsData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetListingDocumentsData.serializer,
        json,
      );
}

abstract class GgetListingDocumentsData_getListingDocuments
    implements
        Built<GgetListingDocumentsData_getListingDocuments,
            GgetListingDocumentsData_getListingDocumentsBuilder> {
  GgetListingDocumentsData_getListingDocuments._();

  factory GgetListingDocumentsData_getListingDocuments(
      [void Function(GgetListingDocumentsData_getListingDocumentsBuilder b)
          updates]) = _$GgetListingDocumentsData_getListingDocuments;

  static void _initializeBuilder(
          GgetListingDocumentsData_getListingDocumentsBuilder b) =>
      b..G__typename = 'KycResult';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String? get status;
  String? get errorCode;
  String? get errorMessage;
  String? get audience;
  String? get countryCode;
  GgetListingDocumentsData_getListingDocuments_state? get state;
  BuiltList<GgetListingDocumentsData_getListingDocuments_requirements?>?
      get requirements;
  BuiltList<GgetListingDocumentsData_getListingDocuments_documents?>?
      get documents;
  GgetListingDocumentsData_getListingDocuments_profile? get profile;
  static Serializer<GgetListingDocumentsData_getListingDocuments>
      get serializer => _$ggetListingDocumentsDataGetListingDocumentsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetListingDocumentsData_getListingDocuments.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetListingDocumentsData_getListingDocuments? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetListingDocumentsData_getListingDocuments.serializer,
        json,
      );
}

abstract class GgetListingDocumentsData_getListingDocuments_state
    implements
        Built<GgetListingDocumentsData_getListingDocuments_state,
            GgetListingDocumentsData_getListingDocuments_stateBuilder> {
  GgetListingDocumentsData_getListingDocuments_state._();

  factory GgetListingDocumentsData_getListingDocuments_state(
      [void Function(
              GgetListingDocumentsData_getListingDocuments_stateBuilder b)
          updates]) = _$GgetListingDocumentsData_getListingDocuments_state;

  static void _initializeBuilder(
          GgetListingDocumentsData_getListingDocuments_stateBuilder b) =>
      b..G__typename = 'KycState';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String? get state;
  BuiltList<String?>? get missingTypeCodes;
  static Serializer<GgetListingDocumentsData_getListingDocuments_state>
      get serializer =>
          _$ggetListingDocumentsDataGetListingDocumentsStateSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetListingDocumentsData_getListingDocuments_state.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetListingDocumentsData_getListingDocuments_state? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetListingDocumentsData_getListingDocuments_state.serializer,
        json,
      );
}

abstract class GgetListingDocumentsData_getListingDocuments_requirements
    implements
        Built<GgetListingDocumentsData_getListingDocuments_requirements,
            GgetListingDocumentsData_getListingDocuments_requirementsBuilder> {
  GgetListingDocumentsData_getListingDocuments_requirements._();

  factory GgetListingDocumentsData_getListingDocuments_requirements(
      [void Function(
              GgetListingDocumentsData_getListingDocuments_requirementsBuilder
                  b)
          updates]) = _$GgetListingDocumentsData_getListingDocuments_requirements;

  static void _initializeBuilder(
          GgetListingDocumentsData_getListingDocuments_requirementsBuilder b) =>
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
  GgetListingDocumentsData_getListingDocuments_requirements_document?
      get document;
  GgetListingDocumentsData_getListingDocuments_requirements_replacement?
      get replacement;
  static Serializer<GgetListingDocumentsData_getListingDocuments_requirements>
      get serializer =>
          _$ggetListingDocumentsDataGetListingDocumentsRequirementsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetListingDocumentsData_getListingDocuments_requirements.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetListingDocumentsData_getListingDocuments_requirements? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetListingDocumentsData_getListingDocuments_requirements.serializer,
        json,
      );
}

abstract class GgetListingDocumentsData_getListingDocuments_requirements_document
    implements
        Built<
            GgetListingDocumentsData_getListingDocuments_requirements_document,
            GgetListingDocumentsData_getListingDocuments_requirements_documentBuilder> {
  GgetListingDocumentsData_getListingDocuments_requirements_document._();

  factory GgetListingDocumentsData_getListingDocuments_requirements_document(
          [void Function(
                  GgetListingDocumentsData_getListingDocuments_requirements_documentBuilder
                      b)
              updates]) =
      _$GgetListingDocumentsData_getListingDocuments_requirements_document;

  static void _initializeBuilder(
          GgetListingDocumentsData_getListingDocuments_requirements_documentBuilder
              b) =>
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
  static Serializer<
          GgetListingDocumentsData_getListingDocuments_requirements_document>
      get serializer =>
          _$ggetListingDocumentsDataGetListingDocumentsRequirementsDocumentSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetListingDocumentsData_getListingDocuments_requirements_document
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetListingDocumentsData_getListingDocuments_requirements_document?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetListingDocumentsData_getListingDocuments_requirements_document
                .serializer,
            json,
          );
}

abstract class GgetListingDocumentsData_getListingDocuments_requirements_replacement
    implements
        Built<
            GgetListingDocumentsData_getListingDocuments_requirements_replacement,
            GgetListingDocumentsData_getListingDocuments_requirements_replacementBuilder> {
  GgetListingDocumentsData_getListingDocuments_requirements_replacement._();

  factory GgetListingDocumentsData_getListingDocuments_requirements_replacement(
          [void Function(
                  GgetListingDocumentsData_getListingDocuments_requirements_replacementBuilder
                      b)
              updates]) =
      _$GgetListingDocumentsData_getListingDocuments_requirements_replacement;

  static void _initializeBuilder(
          GgetListingDocumentsData_getListingDocuments_requirements_replacementBuilder
              b) =>
      b..G__typename = 'KycDocument';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  int? get id;
  String? get status;
  String? get effectiveStatus;
  String? get rejectionReasonCode;
  String? get rejectionComment;
  String? get createdAt;
  static Serializer<
          GgetListingDocumentsData_getListingDocuments_requirements_replacement>
      get serializer =>
          _$ggetListingDocumentsDataGetListingDocumentsRequirementsReplacementSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetListingDocumentsData_getListingDocuments_requirements_replacement
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetListingDocumentsData_getListingDocuments_requirements_replacement?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GgetListingDocumentsData_getListingDocuments_requirements_replacement
                .serializer,
            json,
          );
}

abstract class GgetListingDocumentsData_getListingDocuments_documents
    implements
        Built<GgetListingDocumentsData_getListingDocuments_documents,
            GgetListingDocumentsData_getListingDocuments_documentsBuilder> {
  GgetListingDocumentsData_getListingDocuments_documents._();

  factory GgetListingDocumentsData_getListingDocuments_documents(
      [void Function(
              GgetListingDocumentsData_getListingDocuments_documentsBuilder b)
          updates]) = _$GgetListingDocumentsData_getListingDocuments_documents;

  static void _initializeBuilder(
          GgetListingDocumentsData_getListingDocuments_documentsBuilder b) =>
      b..G__typename = 'KycDocument';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  int? get id;
  String? get typeCode;
  String? get customLabel;
  String? get status;
  String? get effectiveStatus;
  String? get expiresAt;
  static Serializer<GgetListingDocumentsData_getListingDocuments_documents>
      get serializer =>
          _$ggetListingDocumentsDataGetListingDocumentsDocumentsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetListingDocumentsData_getListingDocuments_documents.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetListingDocumentsData_getListingDocuments_documents? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetListingDocumentsData_getListingDocuments_documents.serializer,
        json,
      );
}

abstract class GgetListingDocumentsData_getListingDocuments_profile
    implements
        Built<GgetListingDocumentsData_getListingDocuments_profile,
            GgetListingDocumentsData_getListingDocuments_profileBuilder> {
  GgetListingDocumentsData_getListingDocuments_profile._();

  factory GgetListingDocumentsData_getListingDocuments_profile(
      [void Function(
              GgetListingDocumentsData_getListingDocuments_profileBuilder b)
          updates]) = _$GgetListingDocumentsData_getListingDocuments_profile;

  static void _initializeBuilder(
          GgetListingDocumentsData_getListingDocuments_profileBuilder b) =>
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
  static Serializer<GgetListingDocumentsData_getListingDocuments_profile>
      get serializer =>
          _$ggetListingDocumentsDataGetListingDocumentsProfileSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GgetListingDocumentsData_getListingDocuments_profile.serializer,
        this,
      ) as Map<String, dynamic>);

  static GgetListingDocumentsData_getListingDocuments_profile? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GgetListingDocumentsData_getListingDocuments_profile.serializer,
        json,
      );
}
