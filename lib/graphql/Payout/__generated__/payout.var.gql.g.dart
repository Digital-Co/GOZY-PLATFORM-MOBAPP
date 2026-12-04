// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payout.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GgetPayoutsVars> _$ggetPayoutsVarsSerializer =
    new _$GgetPayoutsVarsSerializer();
Serializer<GconfirmPayoutVars> _$gconfirmPayoutVarsSerializer =
    new _$GconfirmPayoutVarsSerializer();
Serializer<GsetDefaultPayoutVars> _$gsetDefaultPayoutVarsSerializer =
    new _$GsetDefaultPayoutVarsSerializer();
Serializer<GgetPaymentMethodsVars> _$ggetPaymentMethodsVarsSerializer =
    new _$GgetPaymentMethodsVarsSerializer();
Serializer<GaddPayoutVars> _$gaddPayoutVarsSerializer =
    new _$GaddPayoutVarsSerializer();
Serializer<GverifyPayoutVars> _$gverifyPayoutVarsSerializer =
    new _$GverifyPayoutVarsSerializer();
Serializer<GgetPawaPayOptionsVars> _$ggetPawaPayOptionsVarsSerializer =
    new _$GgetPawaPayOptionsVarsSerializer();
Serializer<GinitiatePawaPayDepositVars>
    _$ginitiatePawaPayDepositVarsSerializer =
    new _$GinitiatePawaPayDepositVarsSerializer();
Serializer<GgetPawaPayDepositStatusVars>
    _$ggetPawaPayDepositStatusVarsSerializer =
    new _$GgetPawaPayDepositStatusVarsSerializer();
Serializer<GinitiateEbillingMoovDepositVars>
    _$ginitiateEbillingMoovDepositVarsSerializer =
    new _$GinitiateEbillingMoovDepositVarsSerializer();
Serializer<GgetEbillingPaymentStatusVars>
    _$ggetEbillingPaymentStatusVarsSerializer =
    new _$GgetEbillingPaymentStatusVarsSerializer();
Serializer<GgetEbillingCardPageUrlVars>
    _$ggetEbillingCardPageUrlVarsSerializer =
    new _$GgetEbillingCardPageUrlVarsSerializer();
Serializer<GaddPawaPayPayoutAccountVars>
    _$gaddPawaPayPayoutAccountVarsSerializer =
    new _$GaddPawaPayPayoutAccountVarsSerializer();
Serializer<GgetPayoutBankCountriesVars>
    _$ggetPayoutBankCountriesVarsSerializer =
    new _$GgetPayoutBankCountriesVarsSerializer();
Serializer<GaddBankPayoutVars> _$gaddBankPayoutVarsSerializer =
    new _$GaddBankPayoutVarsSerializer();

class _$GgetPayoutsVarsSerializer
    implements StructuredSerializer<GgetPayoutsVars> {
  @override
  final Iterable<Type> types = const [GgetPayoutsVars, _$GgetPayoutsVars];
  @override
  final String wireName = 'GgetPayoutsVars';

  @override
  Iterable<Object?> serialize(Serializers serializers, GgetPayoutsVars object,
      {FullType specifiedType = FullType.unspecified}) {
    return <Object?>[];
  }

  @override
  GgetPayoutsVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    return new GgetPayoutsVarsBuilder().build();
  }
}

class _$GconfirmPayoutVarsSerializer
    implements StructuredSerializer<GconfirmPayoutVars> {
  @override
  final Iterable<Type> types = const [GconfirmPayoutVars, _$GconfirmPayoutVars];
  @override
  final String wireName = 'GconfirmPayoutVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GconfirmPayoutVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[];
    Object? value;
    value = object.currentAccountId;
    if (value != null) {
      result
        ..add('currentAccountId')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GconfirmPayoutVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GconfirmPayoutVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'currentAccountId':
          result.currentAccountId = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$GsetDefaultPayoutVarsSerializer
    implements StructuredSerializer<GsetDefaultPayoutVars> {
  @override
  final Iterable<Type> types = const [
    GsetDefaultPayoutVars,
    _$GsetDefaultPayoutVars
  ];
  @override
  final String wireName = 'GsetDefaultPayoutVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GsetDefaultPayoutVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(int)),
      'type',
      serializers.serialize(object.type, specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GsetDefaultPayoutVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GsetDefaultPayoutVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'id':
          result.id = serializers.deserialize(value,
              specifiedType: const FullType(int))! as int;
          break;
        case 'type':
          result.type = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
      }
    }

    return result.build();
  }
}

class _$GgetPaymentMethodsVarsSerializer
    implements StructuredSerializer<GgetPaymentMethodsVars> {
  @override
  final Iterable<Type> types = const [
    GgetPaymentMethodsVars,
    _$GgetPaymentMethodsVars
  ];
  @override
  final String wireName = 'GgetPaymentMethodsVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GgetPaymentMethodsVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[];
    Object? value;
    value = object.operation;
    if (value != null) {
      result
        ..add('operation')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.supportedPaymentTypes;
    if (value != null) {
      result
        ..add('supportedPaymentTypes')
        ..add(serializers.serialize(value,
            specifiedType:
                const FullType(BuiltList, const [const FullType(int)])));
    }
    value = object.supportsEbilling;
    if (value != null) {
      result
        ..add('supportsEbilling')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    return result;
  }

  @override
  GgetPaymentMethodsVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GgetPaymentMethodsVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'operation':
          result.operation = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'supportedPaymentTypes':
          result.supportedPaymentTypes.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(BuiltList, const [const FullType(int)]))!
              as BuiltList<Object?>);
          break;
        case 'supportsEbilling':
          result.supportsEbilling = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
      }
    }

    return result.build();
  }
}

class _$GaddPayoutVarsSerializer
    implements StructuredSerializer<GaddPayoutVars> {
  @override
  final Iterable<Type> types = const [GaddPayoutVars, _$GaddPayoutVars];
  @override
  final String wireName = 'GaddPayoutVars';

  @override
  Iterable<Object?> serialize(Serializers serializers, GaddPayoutVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'methodId',
      serializers.serialize(object.methodId,
          specifiedType: const FullType(int)),
      'payEmail',
      serializers.serialize(object.payEmail,
          specifiedType: const FullType(String)),
      'address1',
      serializers.serialize(object.address1,
          specifiedType: const FullType(String)),
      'address2',
      serializers.serialize(object.address2,
          specifiedType: const FullType(String)),
      'city',
      serializers.serialize(object.city, specifiedType: const FullType(String)),
      'state',
      serializers.serialize(object.state,
          specifiedType: const FullType(String)),
      'country',
      serializers.serialize(object.country,
          specifiedType: const FullType(String)),
      'zipcode',
      serializers.serialize(object.zipcode,
          specifiedType: const FullType(String)),
      'currency',
      serializers.serialize(object.currency,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.firstname;
    if (value != null) {
      result
        ..add('firstname')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.lastname;
    if (value != null) {
      result
        ..add('lastname')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.accountNumber;
    if (value != null) {
      result
        ..add('accountNumber')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.routingNumber;
    if (value != null) {
      result
        ..add('routingNumber')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.businessType;
    if (value != null) {
      result
        ..add('businessType')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.accountToken;
    if (value != null) {
      result
        ..add('accountToken')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.personToken;
    if (value != null) {
      result
        ..add('personToken')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GaddPayoutVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GaddPayoutVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'methodId':
          result.methodId = serializers.deserialize(value,
              specifiedType: const FullType(int))! as int;
          break;
        case 'payEmail':
          result.payEmail = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'address1':
          result.address1 = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'address2':
          result.address2 = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'city':
          result.city = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'state':
          result.state = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'country':
          result.country = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'zipcode':
          result.zipcode = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'currency':
          result.currency = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'firstname':
          result.firstname = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'lastname':
          result.lastname = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'accountNumber':
          result.accountNumber = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'routingNumber':
          result.routingNumber = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'businessType':
          result.businessType = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'accountToken':
          result.accountToken = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'personToken':
          result.personToken = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$GverifyPayoutVarsSerializer
    implements StructuredSerializer<GverifyPayoutVars> {
  @override
  final Iterable<Type> types = const [GverifyPayoutVars, _$GverifyPayoutVars];
  @override
  final String wireName = 'GverifyPayoutVars';

  @override
  Iterable<Object?> serialize(Serializers serializers, GverifyPayoutVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[];
    Object? value;
    value = object.stripeAccount;
    if (value != null) {
      result
        ..add('stripeAccount')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GverifyPayoutVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GverifyPayoutVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'stripeAccount':
          result.stripeAccount = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$GgetPawaPayOptionsVarsSerializer
    implements StructuredSerializer<GgetPawaPayOptionsVars> {
  @override
  final Iterable<Type> types = const [
    GgetPawaPayOptionsVars,
    _$GgetPawaPayOptionsVars
  ];
  @override
  final String wireName = 'GgetPawaPayOptionsVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GgetPawaPayOptionsVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'operation',
      serializers.serialize(object.operation,
          specifiedType: const FullType(_i2.GPawaPayOperation)),
    ];
    Object? value;
    value = object.supportsEbilling;
    if (value != null) {
      result
        ..add('supportsEbilling')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    return result;
  }

  @override
  GgetPawaPayOptionsVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GgetPawaPayOptionsVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'operation':
          result.operation = serializers.deserialize(value,
                  specifiedType: const FullType(_i2.GPawaPayOperation))!
              as _i2.GPawaPayOperation;
          break;
        case 'supportsEbilling':
          result.supportsEbilling = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
      }
    }

    return result.build();
  }
}

class _$GinitiatePawaPayDepositVarsSerializer
    implements StructuredSerializer<GinitiatePawaPayDepositVars> {
  @override
  final Iterable<Type> types = const [
    GinitiatePawaPayDepositVars,
    _$GinitiatePawaPayDepositVars
  ];
  @override
  final String wireName = 'GinitiatePawaPayDepositVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GinitiatePawaPayDepositVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'reservationId',
      serializers.serialize(object.reservationId,
          specifiedType: const FullType(int)),
      'country',
      serializers.serialize(object.country,
          specifiedType: const FullType(String)),
      'currency',
      serializers.serialize(object.currency,
          specifiedType: const FullType(String)),
      'phoneNumber',
      serializers.serialize(object.phoneNumber,
          specifiedType: const FullType(String)),
      'provider',
      serializers.serialize(object.provider,
          specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GinitiatePawaPayDepositVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GinitiatePawaPayDepositVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'reservationId':
          result.reservationId = serializers.deserialize(value,
              specifiedType: const FullType(int))! as int;
          break;
        case 'country':
          result.country = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'currency':
          result.currency = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'phoneNumber':
          result.phoneNumber = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'provider':
          result.provider = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
      }
    }

    return result.build();
  }
}

class _$GgetPawaPayDepositStatusVarsSerializer
    implements StructuredSerializer<GgetPawaPayDepositStatusVars> {
  @override
  final Iterable<Type> types = const [
    GgetPawaPayDepositStatusVars,
    _$GgetPawaPayDepositStatusVars
  ];
  @override
  final String wireName = 'GgetPawaPayDepositStatusVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GgetPawaPayDepositStatusVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'reservationId',
      serializers.serialize(object.reservationId,
          specifiedType: const FullType(int)),
    ];

    return result;
  }

  @override
  GgetPawaPayDepositStatusVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GgetPawaPayDepositStatusVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'reservationId':
          result.reservationId = serializers.deserialize(value,
              specifiedType: const FullType(int))! as int;
          break;
      }
    }

    return result.build();
  }
}

class _$GinitiateEbillingMoovDepositVarsSerializer
    implements StructuredSerializer<GinitiateEbillingMoovDepositVars> {
  @override
  final Iterable<Type> types = const [
    GinitiateEbillingMoovDepositVars,
    _$GinitiateEbillingMoovDepositVars
  ];
  @override
  final String wireName = 'GinitiateEbillingMoovDepositVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GinitiateEbillingMoovDepositVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'reservationId',
      serializers.serialize(object.reservationId,
          specifiedType: const FullType(int)),
      'phoneNumber',
      serializers.serialize(object.phoneNumber,
          specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GinitiateEbillingMoovDepositVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GinitiateEbillingMoovDepositVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'reservationId':
          result.reservationId = serializers.deserialize(value,
              specifiedType: const FullType(int))! as int;
          break;
        case 'phoneNumber':
          result.phoneNumber = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
      }
    }

    return result.build();
  }
}

class _$GgetEbillingPaymentStatusVarsSerializer
    implements StructuredSerializer<GgetEbillingPaymentStatusVars> {
  @override
  final Iterable<Type> types = const [
    GgetEbillingPaymentStatusVars,
    _$GgetEbillingPaymentStatusVars
  ];
  @override
  final String wireName = 'GgetEbillingPaymentStatusVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GgetEbillingPaymentStatusVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'reservationId',
      serializers.serialize(object.reservationId,
          specifiedType: const FullType(int)),
    ];

    return result;
  }

  @override
  GgetEbillingPaymentStatusVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GgetEbillingPaymentStatusVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'reservationId':
          result.reservationId = serializers.deserialize(value,
              specifiedType: const FullType(int))! as int;
          break;
      }
    }

    return result.build();
  }
}

class _$GgetEbillingCardPageUrlVarsSerializer
    implements StructuredSerializer<GgetEbillingCardPageUrlVars> {
  @override
  final Iterable<Type> types = const [
    GgetEbillingCardPageUrlVars,
    _$GgetEbillingCardPageUrlVars
  ];
  @override
  final String wireName = 'GgetEbillingCardPageUrlVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GgetEbillingCardPageUrlVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'reservationId',
      serializers.serialize(object.reservationId,
          specifiedType: const FullType(int)),
    ];

    return result;
  }

  @override
  GgetEbillingCardPageUrlVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GgetEbillingCardPageUrlVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'reservationId':
          result.reservationId = serializers.deserialize(value,
              specifiedType: const FullType(int))! as int;
          break;
      }
    }

    return result.build();
  }
}

class _$GaddPawaPayPayoutAccountVarsSerializer
    implements StructuredSerializer<GaddPawaPayPayoutAccountVars> {
  @override
  final Iterable<Type> types = const [
    GaddPawaPayPayoutAccountVars,
    _$GaddPawaPayPayoutAccountVars
  ];
  @override
  final String wireName = 'GaddPawaPayPayoutAccountVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GaddPawaPayPayoutAccountVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'phoneNumber',
      serializers.serialize(object.phoneNumber,
          specifiedType: const FullType(String)),
      'country',
      serializers.serialize(object.country,
          specifiedType: const FullType(String)),
      'currency',
      serializers.serialize(object.currency,
          specifiedType: const FullType(String)),
      'provider',
      serializers.serialize(object.provider,
          specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GaddPawaPayPayoutAccountVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GaddPawaPayPayoutAccountVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'phoneNumber':
          result.phoneNumber = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'country':
          result.country = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'currency':
          result.currency = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'provider':
          result.provider = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
      }
    }

    return result.build();
  }
}

class _$GgetPayoutBankCountriesVarsSerializer
    implements StructuredSerializer<GgetPayoutBankCountriesVars> {
  @override
  final Iterable<Type> types = const [
    GgetPayoutBankCountriesVars,
    _$GgetPayoutBankCountriesVars
  ];
  @override
  final String wireName = 'GgetPayoutBankCountriesVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GgetPayoutBankCountriesVars object,
      {FullType specifiedType = FullType.unspecified}) {
    return <Object?>[];
  }

  @override
  GgetPayoutBankCountriesVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    return new GgetPayoutBankCountriesVarsBuilder().build();
  }
}

class _$GaddBankPayoutVarsSerializer
    implements StructuredSerializer<GaddBankPayoutVars> {
  @override
  final Iterable<Type> types = const [GaddBankPayoutVars, _$GaddBankPayoutVars];
  @override
  final String wireName = 'GaddBankPayoutVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GaddBankPayoutVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'countryCode',
      serializers.serialize(object.countryCode,
          specifiedType: const FullType(String)),
      'currency',
      serializers.serialize(object.currency,
          specifiedType: const FullType(String)),
      'accountHolderName',
      serializers.serialize(object.accountHolderName,
          specifiedType: const FullType(String)),
      'bankName',
      serializers.serialize(object.bankName,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.bankCode;
    if (value != null) {
      result
        ..add('bankCode')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.branchCode;
    if (value != null) {
      result
        ..add('branchCode')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.accountNumber;
    if (value != null) {
      result
        ..add('accountNumber')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.ribKey;
    if (value != null) {
      result
        ..add('ribKey')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.iban;
    if (value != null) {
      result
        ..add('iban')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.bicSwift;
    if (value != null) {
      result
        ..add('bicSwift')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.bankAddress;
    if (value != null) {
      result
        ..add('bankAddress')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GaddBankPayoutVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new GaddBankPayoutVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'countryCode':
          result.countryCode = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'currency':
          result.currency = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'accountHolderName':
          result.accountHolderName = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'bankName':
          result.bankName = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'bankCode':
          result.bankCode = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'branchCode':
          result.branchCode = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'accountNumber':
          result.accountNumber = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'ribKey':
          result.ribKey = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'iban':
          result.iban = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'bicSwift':
          result.bicSwift = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'bankAddress':
          result.bankAddress = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$GgetPayoutsVars extends GgetPayoutsVars {
  factory _$GgetPayoutsVars([void Function(GgetPayoutsVarsBuilder)? updates]) =>
      (new GgetPayoutsVarsBuilder()..update(updates))._build();

  _$GgetPayoutsVars._() : super._();

  @override
  GgetPayoutsVars rebuild(void Function(GgetPayoutsVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetPayoutsVarsBuilder toBuilder() =>
      new GgetPayoutsVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetPayoutsVars;
  }

  @override
  int get hashCode {
    return 810404501;
  }

  @override
  String toString() {
    return newBuiltValueToStringHelper(r'GgetPayoutsVars').toString();
  }
}

class GgetPayoutsVarsBuilder
    implements Builder<GgetPayoutsVars, GgetPayoutsVarsBuilder> {
  _$GgetPayoutsVars? _$v;

  GgetPayoutsVarsBuilder();

  @override
  void replace(GgetPayoutsVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetPayoutsVars;
  }

  @override
  void update(void Function(GgetPayoutsVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetPayoutsVars build() => _build();

  _$GgetPayoutsVars _build() {
    final _$result = _$v ?? new _$GgetPayoutsVars._();
    replace(_$result);
    return _$result;
  }
}

class _$GconfirmPayoutVars extends GconfirmPayoutVars {
  @override
  final String? currentAccountId;

  factory _$GconfirmPayoutVars(
          [void Function(GconfirmPayoutVarsBuilder)? updates]) =>
      (new GconfirmPayoutVarsBuilder()..update(updates))._build();

  _$GconfirmPayoutVars._({this.currentAccountId}) : super._();

  @override
  GconfirmPayoutVars rebuild(
          void Function(GconfirmPayoutVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GconfirmPayoutVarsBuilder toBuilder() =>
      new GconfirmPayoutVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GconfirmPayoutVars &&
        currentAccountId == other.currentAccountId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, currentAccountId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GconfirmPayoutVars')
          ..add('currentAccountId', currentAccountId))
        .toString();
  }
}

class GconfirmPayoutVarsBuilder
    implements Builder<GconfirmPayoutVars, GconfirmPayoutVarsBuilder> {
  _$GconfirmPayoutVars? _$v;

  String? _currentAccountId;
  String? get currentAccountId => _$this._currentAccountId;
  set currentAccountId(String? currentAccountId) =>
      _$this._currentAccountId = currentAccountId;

  GconfirmPayoutVarsBuilder();

  GconfirmPayoutVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _currentAccountId = $v.currentAccountId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GconfirmPayoutVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GconfirmPayoutVars;
  }

  @override
  void update(void Function(GconfirmPayoutVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GconfirmPayoutVars build() => _build();

  _$GconfirmPayoutVars _build() {
    final _$result =
        _$v ?? new _$GconfirmPayoutVars._(currentAccountId: currentAccountId);
    replace(_$result);
    return _$result;
  }
}

class _$GsetDefaultPayoutVars extends GsetDefaultPayoutVars {
  @override
  final int id;
  @override
  final String type;

  factory _$GsetDefaultPayoutVars(
          [void Function(GsetDefaultPayoutVarsBuilder)? updates]) =>
      (new GsetDefaultPayoutVarsBuilder()..update(updates))._build();

  _$GsetDefaultPayoutVars._({required this.id, required this.type})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(id, r'GsetDefaultPayoutVars', 'id');
    BuiltValueNullFieldError.checkNotNull(
        type, r'GsetDefaultPayoutVars', 'type');
  }

  @override
  GsetDefaultPayoutVars rebuild(
          void Function(GsetDefaultPayoutVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GsetDefaultPayoutVarsBuilder toBuilder() =>
      new GsetDefaultPayoutVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GsetDefaultPayoutVars &&
        id == other.id &&
        type == other.type;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GsetDefaultPayoutVars')
          ..add('id', id)
          ..add('type', type))
        .toString();
  }
}

class GsetDefaultPayoutVarsBuilder
    implements Builder<GsetDefaultPayoutVars, GsetDefaultPayoutVarsBuilder> {
  _$GsetDefaultPayoutVars? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  GsetDefaultPayoutVarsBuilder();

  GsetDefaultPayoutVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _type = $v.type;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GsetDefaultPayoutVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GsetDefaultPayoutVars;
  }

  @override
  void update(void Function(GsetDefaultPayoutVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GsetDefaultPayoutVars build() => _build();

  _$GsetDefaultPayoutVars _build() {
    final _$result = _$v ??
        new _$GsetDefaultPayoutVars._(
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'GsetDefaultPayoutVars', 'id'),
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'GsetDefaultPayoutVars', 'type'));
    replace(_$result);
    return _$result;
  }
}

class _$GgetPaymentMethodsVars extends GgetPaymentMethodsVars {
  @override
  final String? operation;
  @override
  final BuiltList<int>? supportedPaymentTypes;
  @override
  final bool? supportsEbilling;

  factory _$GgetPaymentMethodsVars(
          [void Function(GgetPaymentMethodsVarsBuilder)? updates]) =>
      (new GgetPaymentMethodsVarsBuilder()..update(updates))._build();

  _$GgetPaymentMethodsVars._(
      {this.operation, this.supportedPaymentTypes, this.supportsEbilling})
      : super._();

  @override
  GgetPaymentMethodsVars rebuild(
          void Function(GgetPaymentMethodsVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetPaymentMethodsVarsBuilder toBuilder() =>
      new GgetPaymentMethodsVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetPaymentMethodsVars &&
        operation == other.operation &&
        supportedPaymentTypes == other.supportedPaymentTypes &&
        supportsEbilling == other.supportsEbilling;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, operation.hashCode);
    _$hash = $jc(_$hash, supportedPaymentTypes.hashCode);
    _$hash = $jc(_$hash, supportsEbilling.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GgetPaymentMethodsVars')
          ..add('operation', operation)
          ..add('supportedPaymentTypes', supportedPaymentTypes)
          ..add('supportsEbilling', supportsEbilling))
        .toString();
  }
}

class GgetPaymentMethodsVarsBuilder
    implements Builder<GgetPaymentMethodsVars, GgetPaymentMethodsVarsBuilder> {
  _$GgetPaymentMethodsVars? _$v;

  String? _operation;
  String? get operation => _$this._operation;
  set operation(String? operation) => _$this._operation = operation;

  ListBuilder<int>? _supportedPaymentTypes;
  ListBuilder<int> get supportedPaymentTypes =>
      _$this._supportedPaymentTypes ??= new ListBuilder<int>();
  set supportedPaymentTypes(ListBuilder<int>? supportedPaymentTypes) =>
      _$this._supportedPaymentTypes = supportedPaymentTypes;

  bool? _supportsEbilling;
  bool? get supportsEbilling => _$this._supportsEbilling;
  set supportsEbilling(bool? supportsEbilling) =>
      _$this._supportsEbilling = supportsEbilling;

  GgetPaymentMethodsVarsBuilder();

  GgetPaymentMethodsVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _operation = $v.operation;
      _supportedPaymentTypes = $v.supportedPaymentTypes?.toBuilder();
      _supportsEbilling = $v.supportsEbilling;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GgetPaymentMethodsVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetPaymentMethodsVars;
  }

  @override
  void update(void Function(GgetPaymentMethodsVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetPaymentMethodsVars build() => _build();

  _$GgetPaymentMethodsVars _build() {
    _$GgetPaymentMethodsVars _$result;
    try {
      _$result = _$v ??
          new _$GgetPaymentMethodsVars._(
              operation: operation,
              supportedPaymentTypes: _supportedPaymentTypes?.build(),
              supportsEbilling: supportsEbilling);
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'supportedPaymentTypes';
        _supportedPaymentTypes?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'GgetPaymentMethodsVars', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GaddPayoutVars extends GaddPayoutVars {
  @override
  final int methodId;
  @override
  final String payEmail;
  @override
  final String address1;
  @override
  final String address2;
  @override
  final String city;
  @override
  final String state;
  @override
  final String country;
  @override
  final String zipcode;
  @override
  final String currency;
  @override
  final String? firstname;
  @override
  final String? lastname;
  @override
  final String? accountNumber;
  @override
  final String? routingNumber;
  @override
  final String? businessType;
  @override
  final String? accountToken;
  @override
  final String? personToken;

  factory _$GaddPayoutVars([void Function(GaddPayoutVarsBuilder)? updates]) =>
      (new GaddPayoutVarsBuilder()..update(updates))._build();

  _$GaddPayoutVars._(
      {required this.methodId,
      required this.payEmail,
      required this.address1,
      required this.address2,
      required this.city,
      required this.state,
      required this.country,
      required this.zipcode,
      required this.currency,
      this.firstname,
      this.lastname,
      this.accountNumber,
      this.routingNumber,
      this.businessType,
      this.accountToken,
      this.personToken})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        methodId, r'GaddPayoutVars', 'methodId');
    BuiltValueNullFieldError.checkNotNull(
        payEmail, r'GaddPayoutVars', 'payEmail');
    BuiltValueNullFieldError.checkNotNull(
        address1, r'GaddPayoutVars', 'address1');
    BuiltValueNullFieldError.checkNotNull(
        address2, r'GaddPayoutVars', 'address2');
    BuiltValueNullFieldError.checkNotNull(city, r'GaddPayoutVars', 'city');
    BuiltValueNullFieldError.checkNotNull(state, r'GaddPayoutVars', 'state');
    BuiltValueNullFieldError.checkNotNull(
        country, r'GaddPayoutVars', 'country');
    BuiltValueNullFieldError.checkNotNull(
        zipcode, r'GaddPayoutVars', 'zipcode');
    BuiltValueNullFieldError.checkNotNull(
        currency, r'GaddPayoutVars', 'currency');
  }

  @override
  GaddPayoutVars rebuild(void Function(GaddPayoutVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GaddPayoutVarsBuilder toBuilder() =>
      new GaddPayoutVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GaddPayoutVars &&
        methodId == other.methodId &&
        payEmail == other.payEmail &&
        address1 == other.address1 &&
        address2 == other.address2 &&
        city == other.city &&
        state == other.state &&
        country == other.country &&
        zipcode == other.zipcode &&
        currency == other.currency &&
        firstname == other.firstname &&
        lastname == other.lastname &&
        accountNumber == other.accountNumber &&
        routingNumber == other.routingNumber &&
        businessType == other.businessType &&
        accountToken == other.accountToken &&
        personToken == other.personToken;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, methodId.hashCode);
    _$hash = $jc(_$hash, payEmail.hashCode);
    _$hash = $jc(_$hash, address1.hashCode);
    _$hash = $jc(_$hash, address2.hashCode);
    _$hash = $jc(_$hash, city.hashCode);
    _$hash = $jc(_$hash, state.hashCode);
    _$hash = $jc(_$hash, country.hashCode);
    _$hash = $jc(_$hash, zipcode.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, firstname.hashCode);
    _$hash = $jc(_$hash, lastname.hashCode);
    _$hash = $jc(_$hash, accountNumber.hashCode);
    _$hash = $jc(_$hash, routingNumber.hashCode);
    _$hash = $jc(_$hash, businessType.hashCode);
    _$hash = $jc(_$hash, accountToken.hashCode);
    _$hash = $jc(_$hash, personToken.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GaddPayoutVars')
          ..add('methodId', methodId)
          ..add('payEmail', payEmail)
          ..add('address1', address1)
          ..add('address2', address2)
          ..add('city', city)
          ..add('state', state)
          ..add('country', country)
          ..add('zipcode', zipcode)
          ..add('currency', currency)
          ..add('firstname', firstname)
          ..add('lastname', lastname)
          ..add('accountNumber', accountNumber)
          ..add('routingNumber', routingNumber)
          ..add('businessType', businessType)
          ..add('accountToken', accountToken)
          ..add('personToken', personToken))
        .toString();
  }
}

class GaddPayoutVarsBuilder
    implements Builder<GaddPayoutVars, GaddPayoutVarsBuilder> {
  _$GaddPayoutVars? _$v;

  int? _methodId;
  int? get methodId => _$this._methodId;
  set methodId(int? methodId) => _$this._methodId = methodId;

  String? _payEmail;
  String? get payEmail => _$this._payEmail;
  set payEmail(String? payEmail) => _$this._payEmail = payEmail;

  String? _address1;
  String? get address1 => _$this._address1;
  set address1(String? address1) => _$this._address1 = address1;

  String? _address2;
  String? get address2 => _$this._address2;
  set address2(String? address2) => _$this._address2 = address2;

  String? _city;
  String? get city => _$this._city;
  set city(String? city) => _$this._city = city;

  String? _state;
  String? get state => _$this._state;
  set state(String? state) => _$this._state = state;

  String? _country;
  String? get country => _$this._country;
  set country(String? country) => _$this._country = country;

  String? _zipcode;
  String? get zipcode => _$this._zipcode;
  set zipcode(String? zipcode) => _$this._zipcode = zipcode;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  String? _firstname;
  String? get firstname => _$this._firstname;
  set firstname(String? firstname) => _$this._firstname = firstname;

  String? _lastname;
  String? get lastname => _$this._lastname;
  set lastname(String? lastname) => _$this._lastname = lastname;

  String? _accountNumber;
  String? get accountNumber => _$this._accountNumber;
  set accountNumber(String? accountNumber) =>
      _$this._accountNumber = accountNumber;

  String? _routingNumber;
  String? get routingNumber => _$this._routingNumber;
  set routingNumber(String? routingNumber) =>
      _$this._routingNumber = routingNumber;

  String? _businessType;
  String? get businessType => _$this._businessType;
  set businessType(String? businessType) => _$this._businessType = businessType;

  String? _accountToken;
  String? get accountToken => _$this._accountToken;
  set accountToken(String? accountToken) => _$this._accountToken = accountToken;

  String? _personToken;
  String? get personToken => _$this._personToken;
  set personToken(String? personToken) => _$this._personToken = personToken;

  GaddPayoutVarsBuilder();

  GaddPayoutVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _methodId = $v.methodId;
      _payEmail = $v.payEmail;
      _address1 = $v.address1;
      _address2 = $v.address2;
      _city = $v.city;
      _state = $v.state;
      _country = $v.country;
      _zipcode = $v.zipcode;
      _currency = $v.currency;
      _firstname = $v.firstname;
      _lastname = $v.lastname;
      _accountNumber = $v.accountNumber;
      _routingNumber = $v.routingNumber;
      _businessType = $v.businessType;
      _accountToken = $v.accountToken;
      _personToken = $v.personToken;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GaddPayoutVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GaddPayoutVars;
  }

  @override
  void update(void Function(GaddPayoutVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GaddPayoutVars build() => _build();

  _$GaddPayoutVars _build() {
    final _$result = _$v ??
        new _$GaddPayoutVars._(
            methodId: BuiltValueNullFieldError.checkNotNull(
                methodId, r'GaddPayoutVars', 'methodId'),
            payEmail: BuiltValueNullFieldError.checkNotNull(
                payEmail, r'GaddPayoutVars', 'payEmail'),
            address1: BuiltValueNullFieldError.checkNotNull(
                address1, r'GaddPayoutVars', 'address1'),
            address2: BuiltValueNullFieldError.checkNotNull(
                address2, r'GaddPayoutVars', 'address2'),
            city: BuiltValueNullFieldError.checkNotNull(
                city, r'GaddPayoutVars', 'city'),
            state: BuiltValueNullFieldError.checkNotNull(
                state, r'GaddPayoutVars', 'state'),
            country: BuiltValueNullFieldError.checkNotNull(
                country, r'GaddPayoutVars', 'country'),
            zipcode: BuiltValueNullFieldError.checkNotNull(
                zipcode, r'GaddPayoutVars', 'zipcode'),
            currency: BuiltValueNullFieldError.checkNotNull(
                currency, r'GaddPayoutVars', 'currency'),
            firstname: firstname,
            lastname: lastname,
            accountNumber: accountNumber,
            routingNumber: routingNumber,
            businessType: businessType,
            accountToken: accountToken,
            personToken: personToken);
    replace(_$result);
    return _$result;
  }
}

class _$GverifyPayoutVars extends GverifyPayoutVars {
  @override
  final String? stripeAccount;

  factory _$GverifyPayoutVars(
          [void Function(GverifyPayoutVarsBuilder)? updates]) =>
      (new GverifyPayoutVarsBuilder()..update(updates))._build();

  _$GverifyPayoutVars._({this.stripeAccount}) : super._();

  @override
  GverifyPayoutVars rebuild(void Function(GverifyPayoutVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GverifyPayoutVarsBuilder toBuilder() =>
      new GverifyPayoutVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GverifyPayoutVars && stripeAccount == other.stripeAccount;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, stripeAccount.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GverifyPayoutVars')
          ..add('stripeAccount', stripeAccount))
        .toString();
  }
}

class GverifyPayoutVarsBuilder
    implements Builder<GverifyPayoutVars, GverifyPayoutVarsBuilder> {
  _$GverifyPayoutVars? _$v;

  String? _stripeAccount;
  String? get stripeAccount => _$this._stripeAccount;
  set stripeAccount(String? stripeAccount) =>
      _$this._stripeAccount = stripeAccount;

  GverifyPayoutVarsBuilder();

  GverifyPayoutVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _stripeAccount = $v.stripeAccount;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GverifyPayoutVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GverifyPayoutVars;
  }

  @override
  void update(void Function(GverifyPayoutVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GverifyPayoutVars build() => _build();

  _$GverifyPayoutVars _build() {
    final _$result =
        _$v ?? new _$GverifyPayoutVars._(stripeAccount: stripeAccount);
    replace(_$result);
    return _$result;
  }
}

class _$GgetPawaPayOptionsVars extends GgetPawaPayOptionsVars {
  @override
  final _i2.GPawaPayOperation operation;
  @override
  final bool? supportsEbilling;

  factory _$GgetPawaPayOptionsVars(
          [void Function(GgetPawaPayOptionsVarsBuilder)? updates]) =>
      (new GgetPawaPayOptionsVarsBuilder()..update(updates))._build();

  _$GgetPawaPayOptionsVars._({required this.operation, this.supportsEbilling})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        operation, r'GgetPawaPayOptionsVars', 'operation');
  }

  @override
  GgetPawaPayOptionsVars rebuild(
          void Function(GgetPawaPayOptionsVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetPawaPayOptionsVarsBuilder toBuilder() =>
      new GgetPawaPayOptionsVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetPawaPayOptionsVars &&
        operation == other.operation &&
        supportsEbilling == other.supportsEbilling;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, operation.hashCode);
    _$hash = $jc(_$hash, supportsEbilling.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GgetPawaPayOptionsVars')
          ..add('operation', operation)
          ..add('supportsEbilling', supportsEbilling))
        .toString();
  }
}

class GgetPawaPayOptionsVarsBuilder
    implements Builder<GgetPawaPayOptionsVars, GgetPawaPayOptionsVarsBuilder> {
  _$GgetPawaPayOptionsVars? _$v;

  _i2.GPawaPayOperation? _operation;
  _i2.GPawaPayOperation? get operation => _$this._operation;
  set operation(_i2.GPawaPayOperation? operation) =>
      _$this._operation = operation;

  bool? _supportsEbilling;
  bool? get supportsEbilling => _$this._supportsEbilling;
  set supportsEbilling(bool? supportsEbilling) =>
      _$this._supportsEbilling = supportsEbilling;

  GgetPawaPayOptionsVarsBuilder();

  GgetPawaPayOptionsVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _operation = $v.operation;
      _supportsEbilling = $v.supportsEbilling;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GgetPawaPayOptionsVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetPawaPayOptionsVars;
  }

  @override
  void update(void Function(GgetPawaPayOptionsVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetPawaPayOptionsVars build() => _build();

  _$GgetPawaPayOptionsVars _build() {
    final _$result = _$v ??
        new _$GgetPawaPayOptionsVars._(
            operation: BuiltValueNullFieldError.checkNotNull(
                operation, r'GgetPawaPayOptionsVars', 'operation'),
            supportsEbilling: supportsEbilling);
    replace(_$result);
    return _$result;
  }
}

class _$GinitiatePawaPayDepositVars extends GinitiatePawaPayDepositVars {
  @override
  final int reservationId;
  @override
  final String country;
  @override
  final String currency;
  @override
  final String phoneNumber;
  @override
  final String provider;

  factory _$GinitiatePawaPayDepositVars(
          [void Function(GinitiatePawaPayDepositVarsBuilder)? updates]) =>
      (new GinitiatePawaPayDepositVarsBuilder()..update(updates))._build();

  _$GinitiatePawaPayDepositVars._(
      {required this.reservationId,
      required this.country,
      required this.currency,
      required this.phoneNumber,
      required this.provider})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        reservationId, r'GinitiatePawaPayDepositVars', 'reservationId');
    BuiltValueNullFieldError.checkNotNull(
        country, r'GinitiatePawaPayDepositVars', 'country');
    BuiltValueNullFieldError.checkNotNull(
        currency, r'GinitiatePawaPayDepositVars', 'currency');
    BuiltValueNullFieldError.checkNotNull(
        phoneNumber, r'GinitiatePawaPayDepositVars', 'phoneNumber');
    BuiltValueNullFieldError.checkNotNull(
        provider, r'GinitiatePawaPayDepositVars', 'provider');
  }

  @override
  GinitiatePawaPayDepositVars rebuild(
          void Function(GinitiatePawaPayDepositVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GinitiatePawaPayDepositVarsBuilder toBuilder() =>
      new GinitiatePawaPayDepositVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GinitiatePawaPayDepositVars &&
        reservationId == other.reservationId &&
        country == other.country &&
        currency == other.currency &&
        phoneNumber == other.phoneNumber &&
        provider == other.provider;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, reservationId.hashCode);
    _$hash = $jc(_$hash, country.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, phoneNumber.hashCode);
    _$hash = $jc(_$hash, provider.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GinitiatePawaPayDepositVars')
          ..add('reservationId', reservationId)
          ..add('country', country)
          ..add('currency', currency)
          ..add('phoneNumber', phoneNumber)
          ..add('provider', provider))
        .toString();
  }
}

class GinitiatePawaPayDepositVarsBuilder
    implements
        Builder<GinitiatePawaPayDepositVars,
            GinitiatePawaPayDepositVarsBuilder> {
  _$GinitiatePawaPayDepositVars? _$v;

  int? _reservationId;
  int? get reservationId => _$this._reservationId;
  set reservationId(int? reservationId) =>
      _$this._reservationId = reservationId;

  String? _country;
  String? get country => _$this._country;
  set country(String? country) => _$this._country = country;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  String? _phoneNumber;
  String? get phoneNumber => _$this._phoneNumber;
  set phoneNumber(String? phoneNumber) => _$this._phoneNumber = phoneNumber;

  String? _provider;
  String? get provider => _$this._provider;
  set provider(String? provider) => _$this._provider = provider;

  GinitiatePawaPayDepositVarsBuilder();

  GinitiatePawaPayDepositVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _reservationId = $v.reservationId;
      _country = $v.country;
      _currency = $v.currency;
      _phoneNumber = $v.phoneNumber;
      _provider = $v.provider;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GinitiatePawaPayDepositVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GinitiatePawaPayDepositVars;
  }

  @override
  void update(void Function(GinitiatePawaPayDepositVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GinitiatePawaPayDepositVars build() => _build();

  _$GinitiatePawaPayDepositVars _build() {
    final _$result = _$v ??
        new _$GinitiatePawaPayDepositVars._(
            reservationId: BuiltValueNullFieldError.checkNotNull(
                reservationId, r'GinitiatePawaPayDepositVars', 'reservationId'),
            country: BuiltValueNullFieldError.checkNotNull(
                country, r'GinitiatePawaPayDepositVars', 'country'),
            currency: BuiltValueNullFieldError.checkNotNull(
                currency, r'GinitiatePawaPayDepositVars', 'currency'),
            phoneNumber: BuiltValueNullFieldError.checkNotNull(
                phoneNumber, r'GinitiatePawaPayDepositVars', 'phoneNumber'),
            provider: BuiltValueNullFieldError.checkNotNull(
                provider, r'GinitiatePawaPayDepositVars', 'provider'));
    replace(_$result);
    return _$result;
  }
}

class _$GgetPawaPayDepositStatusVars extends GgetPawaPayDepositStatusVars {
  @override
  final int reservationId;

  factory _$GgetPawaPayDepositStatusVars(
          [void Function(GgetPawaPayDepositStatusVarsBuilder)? updates]) =>
      (new GgetPawaPayDepositStatusVarsBuilder()..update(updates))._build();

  _$GgetPawaPayDepositStatusVars._({required this.reservationId}) : super._() {
    BuiltValueNullFieldError.checkNotNull(
        reservationId, r'GgetPawaPayDepositStatusVars', 'reservationId');
  }

  @override
  GgetPawaPayDepositStatusVars rebuild(
          void Function(GgetPawaPayDepositStatusVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetPawaPayDepositStatusVarsBuilder toBuilder() =>
      new GgetPawaPayDepositStatusVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetPawaPayDepositStatusVars &&
        reservationId == other.reservationId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, reservationId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GgetPawaPayDepositStatusVars')
          ..add('reservationId', reservationId))
        .toString();
  }
}

class GgetPawaPayDepositStatusVarsBuilder
    implements
        Builder<GgetPawaPayDepositStatusVars,
            GgetPawaPayDepositStatusVarsBuilder> {
  _$GgetPawaPayDepositStatusVars? _$v;

  int? _reservationId;
  int? get reservationId => _$this._reservationId;
  set reservationId(int? reservationId) =>
      _$this._reservationId = reservationId;

  GgetPawaPayDepositStatusVarsBuilder();

  GgetPawaPayDepositStatusVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _reservationId = $v.reservationId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GgetPawaPayDepositStatusVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetPawaPayDepositStatusVars;
  }

  @override
  void update(void Function(GgetPawaPayDepositStatusVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetPawaPayDepositStatusVars build() => _build();

  _$GgetPawaPayDepositStatusVars _build() {
    final _$result = _$v ??
        new _$GgetPawaPayDepositStatusVars._(
            reservationId: BuiltValueNullFieldError.checkNotNull(reservationId,
                r'GgetPawaPayDepositStatusVars', 'reservationId'));
    replace(_$result);
    return _$result;
  }
}

class _$GinitiateEbillingMoovDepositVars
    extends GinitiateEbillingMoovDepositVars {
  @override
  final int reservationId;
  @override
  final String phoneNumber;

  factory _$GinitiateEbillingMoovDepositVars(
          [void Function(GinitiateEbillingMoovDepositVarsBuilder)? updates]) =>
      (new GinitiateEbillingMoovDepositVarsBuilder()..update(updates))._build();

  _$GinitiateEbillingMoovDepositVars._(
      {required this.reservationId, required this.phoneNumber})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        reservationId, r'GinitiateEbillingMoovDepositVars', 'reservationId');
    BuiltValueNullFieldError.checkNotNull(
        phoneNumber, r'GinitiateEbillingMoovDepositVars', 'phoneNumber');
  }

  @override
  GinitiateEbillingMoovDepositVars rebuild(
          void Function(GinitiateEbillingMoovDepositVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GinitiateEbillingMoovDepositVarsBuilder toBuilder() =>
      new GinitiateEbillingMoovDepositVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GinitiateEbillingMoovDepositVars &&
        reservationId == other.reservationId &&
        phoneNumber == other.phoneNumber;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, reservationId.hashCode);
    _$hash = $jc(_$hash, phoneNumber.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GinitiateEbillingMoovDepositVars')
          ..add('reservationId', reservationId)
          ..add('phoneNumber', phoneNumber))
        .toString();
  }
}

class GinitiateEbillingMoovDepositVarsBuilder
    implements
        Builder<GinitiateEbillingMoovDepositVars,
            GinitiateEbillingMoovDepositVarsBuilder> {
  _$GinitiateEbillingMoovDepositVars? _$v;

  int? _reservationId;
  int? get reservationId => _$this._reservationId;
  set reservationId(int? reservationId) =>
      _$this._reservationId = reservationId;

  String? _phoneNumber;
  String? get phoneNumber => _$this._phoneNumber;
  set phoneNumber(String? phoneNumber) => _$this._phoneNumber = phoneNumber;

  GinitiateEbillingMoovDepositVarsBuilder();

  GinitiateEbillingMoovDepositVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _reservationId = $v.reservationId;
      _phoneNumber = $v.phoneNumber;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GinitiateEbillingMoovDepositVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GinitiateEbillingMoovDepositVars;
  }

  @override
  void update(void Function(GinitiateEbillingMoovDepositVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GinitiateEbillingMoovDepositVars build() => _build();

  _$GinitiateEbillingMoovDepositVars _build() {
    final _$result = _$v ??
        new _$GinitiateEbillingMoovDepositVars._(
            reservationId: BuiltValueNullFieldError.checkNotNull(reservationId,
                r'GinitiateEbillingMoovDepositVars', 'reservationId'),
            phoneNumber: BuiltValueNullFieldError.checkNotNull(phoneNumber,
                r'GinitiateEbillingMoovDepositVars', 'phoneNumber'));
    replace(_$result);
    return _$result;
  }
}

class _$GgetEbillingPaymentStatusVars extends GgetEbillingPaymentStatusVars {
  @override
  final int reservationId;

  factory _$GgetEbillingPaymentStatusVars(
          [void Function(GgetEbillingPaymentStatusVarsBuilder)? updates]) =>
      (new GgetEbillingPaymentStatusVarsBuilder()..update(updates))._build();

  _$GgetEbillingPaymentStatusVars._({required this.reservationId}) : super._() {
    BuiltValueNullFieldError.checkNotNull(
        reservationId, r'GgetEbillingPaymentStatusVars', 'reservationId');
  }

  @override
  GgetEbillingPaymentStatusVars rebuild(
          void Function(GgetEbillingPaymentStatusVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetEbillingPaymentStatusVarsBuilder toBuilder() =>
      new GgetEbillingPaymentStatusVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetEbillingPaymentStatusVars &&
        reservationId == other.reservationId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, reservationId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GgetEbillingPaymentStatusVars')
          ..add('reservationId', reservationId))
        .toString();
  }
}

class GgetEbillingPaymentStatusVarsBuilder
    implements
        Builder<GgetEbillingPaymentStatusVars,
            GgetEbillingPaymentStatusVarsBuilder> {
  _$GgetEbillingPaymentStatusVars? _$v;

  int? _reservationId;
  int? get reservationId => _$this._reservationId;
  set reservationId(int? reservationId) =>
      _$this._reservationId = reservationId;

  GgetEbillingPaymentStatusVarsBuilder();

  GgetEbillingPaymentStatusVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _reservationId = $v.reservationId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GgetEbillingPaymentStatusVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetEbillingPaymentStatusVars;
  }

  @override
  void update(void Function(GgetEbillingPaymentStatusVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetEbillingPaymentStatusVars build() => _build();

  _$GgetEbillingPaymentStatusVars _build() {
    final _$result = _$v ??
        new _$GgetEbillingPaymentStatusVars._(
            reservationId: BuiltValueNullFieldError.checkNotNull(reservationId,
                r'GgetEbillingPaymentStatusVars', 'reservationId'));
    replace(_$result);
    return _$result;
  }
}

class _$GgetEbillingCardPageUrlVars extends GgetEbillingCardPageUrlVars {
  @override
  final int reservationId;

  factory _$GgetEbillingCardPageUrlVars(
          [void Function(GgetEbillingCardPageUrlVarsBuilder)? updates]) =>
      (new GgetEbillingCardPageUrlVarsBuilder()..update(updates))._build();

  _$GgetEbillingCardPageUrlVars._({required this.reservationId}) : super._() {
    BuiltValueNullFieldError.checkNotNull(
        reservationId, r'GgetEbillingCardPageUrlVars', 'reservationId');
  }

  @override
  GgetEbillingCardPageUrlVars rebuild(
          void Function(GgetEbillingCardPageUrlVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetEbillingCardPageUrlVarsBuilder toBuilder() =>
      new GgetEbillingCardPageUrlVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetEbillingCardPageUrlVars &&
        reservationId == other.reservationId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, reservationId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GgetEbillingCardPageUrlVars')
          ..add('reservationId', reservationId))
        .toString();
  }
}

class GgetEbillingCardPageUrlVarsBuilder
    implements
        Builder<GgetEbillingCardPageUrlVars,
            GgetEbillingCardPageUrlVarsBuilder> {
  _$GgetEbillingCardPageUrlVars? _$v;

  int? _reservationId;
  int? get reservationId => _$this._reservationId;
  set reservationId(int? reservationId) =>
      _$this._reservationId = reservationId;

  GgetEbillingCardPageUrlVarsBuilder();

  GgetEbillingCardPageUrlVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _reservationId = $v.reservationId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GgetEbillingCardPageUrlVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetEbillingCardPageUrlVars;
  }

  @override
  void update(void Function(GgetEbillingCardPageUrlVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetEbillingCardPageUrlVars build() => _build();

  _$GgetEbillingCardPageUrlVars _build() {
    final _$result = _$v ??
        new _$GgetEbillingCardPageUrlVars._(
            reservationId: BuiltValueNullFieldError.checkNotNull(reservationId,
                r'GgetEbillingCardPageUrlVars', 'reservationId'));
    replace(_$result);
    return _$result;
  }
}

class _$GaddPawaPayPayoutAccountVars extends GaddPawaPayPayoutAccountVars {
  @override
  final String phoneNumber;
  @override
  final String country;
  @override
  final String currency;
  @override
  final String provider;

  factory _$GaddPawaPayPayoutAccountVars(
          [void Function(GaddPawaPayPayoutAccountVarsBuilder)? updates]) =>
      (new GaddPawaPayPayoutAccountVarsBuilder()..update(updates))._build();

  _$GaddPawaPayPayoutAccountVars._(
      {required this.phoneNumber,
      required this.country,
      required this.currency,
      required this.provider})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        phoneNumber, r'GaddPawaPayPayoutAccountVars', 'phoneNumber');
    BuiltValueNullFieldError.checkNotNull(
        country, r'GaddPawaPayPayoutAccountVars', 'country');
    BuiltValueNullFieldError.checkNotNull(
        currency, r'GaddPawaPayPayoutAccountVars', 'currency');
    BuiltValueNullFieldError.checkNotNull(
        provider, r'GaddPawaPayPayoutAccountVars', 'provider');
  }

  @override
  GaddPawaPayPayoutAccountVars rebuild(
          void Function(GaddPawaPayPayoutAccountVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GaddPawaPayPayoutAccountVarsBuilder toBuilder() =>
      new GaddPawaPayPayoutAccountVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GaddPawaPayPayoutAccountVars &&
        phoneNumber == other.phoneNumber &&
        country == other.country &&
        currency == other.currency &&
        provider == other.provider;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, phoneNumber.hashCode);
    _$hash = $jc(_$hash, country.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, provider.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GaddPawaPayPayoutAccountVars')
          ..add('phoneNumber', phoneNumber)
          ..add('country', country)
          ..add('currency', currency)
          ..add('provider', provider))
        .toString();
  }
}

class GaddPawaPayPayoutAccountVarsBuilder
    implements
        Builder<GaddPawaPayPayoutAccountVars,
            GaddPawaPayPayoutAccountVarsBuilder> {
  _$GaddPawaPayPayoutAccountVars? _$v;

  String? _phoneNumber;
  String? get phoneNumber => _$this._phoneNumber;
  set phoneNumber(String? phoneNumber) => _$this._phoneNumber = phoneNumber;

  String? _country;
  String? get country => _$this._country;
  set country(String? country) => _$this._country = country;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  String? _provider;
  String? get provider => _$this._provider;
  set provider(String? provider) => _$this._provider = provider;

  GaddPawaPayPayoutAccountVarsBuilder();

  GaddPawaPayPayoutAccountVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _phoneNumber = $v.phoneNumber;
      _country = $v.country;
      _currency = $v.currency;
      _provider = $v.provider;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GaddPawaPayPayoutAccountVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GaddPawaPayPayoutAccountVars;
  }

  @override
  void update(void Function(GaddPawaPayPayoutAccountVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GaddPawaPayPayoutAccountVars build() => _build();

  _$GaddPawaPayPayoutAccountVars _build() {
    final _$result = _$v ??
        new _$GaddPawaPayPayoutAccountVars._(
            phoneNumber: BuiltValueNullFieldError.checkNotNull(
                phoneNumber, r'GaddPawaPayPayoutAccountVars', 'phoneNumber'),
            country: BuiltValueNullFieldError.checkNotNull(
                country, r'GaddPawaPayPayoutAccountVars', 'country'),
            currency: BuiltValueNullFieldError.checkNotNull(
                currency, r'GaddPawaPayPayoutAccountVars', 'currency'),
            provider: BuiltValueNullFieldError.checkNotNull(
                provider, r'GaddPawaPayPayoutAccountVars', 'provider'));
    replace(_$result);
    return _$result;
  }
}

class _$GgetPayoutBankCountriesVars extends GgetPayoutBankCountriesVars {
  factory _$GgetPayoutBankCountriesVars(
          [void Function(GgetPayoutBankCountriesVarsBuilder)? updates]) =>
      (new GgetPayoutBankCountriesVarsBuilder()..update(updates))._build();

  _$GgetPayoutBankCountriesVars._() : super._();

  @override
  GgetPayoutBankCountriesVars rebuild(
          void Function(GgetPayoutBankCountriesVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GgetPayoutBankCountriesVarsBuilder toBuilder() =>
      new GgetPayoutBankCountriesVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GgetPayoutBankCountriesVars;
  }

  @override
  int get hashCode {
    return 23734284;
  }

  @override
  String toString() {
    return newBuiltValueToStringHelper(r'GgetPayoutBankCountriesVars')
        .toString();
  }
}

class GgetPayoutBankCountriesVarsBuilder
    implements
        Builder<GgetPayoutBankCountriesVars,
            GgetPayoutBankCountriesVarsBuilder> {
  _$GgetPayoutBankCountriesVars? _$v;

  GgetPayoutBankCountriesVarsBuilder();

  @override
  void replace(GgetPayoutBankCountriesVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GgetPayoutBankCountriesVars;
  }

  @override
  void update(void Function(GgetPayoutBankCountriesVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GgetPayoutBankCountriesVars build() => _build();

  _$GgetPayoutBankCountriesVars _build() {
    final _$result = _$v ?? new _$GgetPayoutBankCountriesVars._();
    replace(_$result);
    return _$result;
  }
}

class _$GaddBankPayoutVars extends GaddBankPayoutVars {
  @override
  final String countryCode;
  @override
  final String currency;
  @override
  final String accountHolderName;
  @override
  final String bankName;
  @override
  final String? bankCode;
  @override
  final String? branchCode;
  @override
  final String? accountNumber;
  @override
  final String? ribKey;
  @override
  final String? iban;
  @override
  final String? bicSwift;
  @override
  final String? bankAddress;

  factory _$GaddBankPayoutVars(
          [void Function(GaddBankPayoutVarsBuilder)? updates]) =>
      (new GaddBankPayoutVarsBuilder()..update(updates))._build();

  _$GaddBankPayoutVars._(
      {required this.countryCode,
      required this.currency,
      required this.accountHolderName,
      required this.bankName,
      this.bankCode,
      this.branchCode,
      this.accountNumber,
      this.ribKey,
      this.iban,
      this.bicSwift,
      this.bankAddress})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        countryCode, r'GaddBankPayoutVars', 'countryCode');
    BuiltValueNullFieldError.checkNotNull(
        currency, r'GaddBankPayoutVars', 'currency');
    BuiltValueNullFieldError.checkNotNull(
        accountHolderName, r'GaddBankPayoutVars', 'accountHolderName');
    BuiltValueNullFieldError.checkNotNull(
        bankName, r'GaddBankPayoutVars', 'bankName');
  }

  @override
  GaddBankPayoutVars rebuild(
          void Function(GaddBankPayoutVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GaddBankPayoutVarsBuilder toBuilder() =>
      new GaddBankPayoutVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GaddBankPayoutVars &&
        countryCode == other.countryCode &&
        currency == other.currency &&
        accountHolderName == other.accountHolderName &&
        bankName == other.bankName &&
        bankCode == other.bankCode &&
        branchCode == other.branchCode &&
        accountNumber == other.accountNumber &&
        ribKey == other.ribKey &&
        iban == other.iban &&
        bicSwift == other.bicSwift &&
        bankAddress == other.bankAddress;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, countryCode.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, accountHolderName.hashCode);
    _$hash = $jc(_$hash, bankName.hashCode);
    _$hash = $jc(_$hash, bankCode.hashCode);
    _$hash = $jc(_$hash, branchCode.hashCode);
    _$hash = $jc(_$hash, accountNumber.hashCode);
    _$hash = $jc(_$hash, ribKey.hashCode);
    _$hash = $jc(_$hash, iban.hashCode);
    _$hash = $jc(_$hash, bicSwift.hashCode);
    _$hash = $jc(_$hash, bankAddress.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GaddBankPayoutVars')
          ..add('countryCode', countryCode)
          ..add('currency', currency)
          ..add('accountHolderName', accountHolderName)
          ..add('bankName', bankName)
          ..add('bankCode', bankCode)
          ..add('branchCode', branchCode)
          ..add('accountNumber', accountNumber)
          ..add('ribKey', ribKey)
          ..add('iban', iban)
          ..add('bicSwift', bicSwift)
          ..add('bankAddress', bankAddress))
        .toString();
  }
}

class GaddBankPayoutVarsBuilder
    implements Builder<GaddBankPayoutVars, GaddBankPayoutVarsBuilder> {
  _$GaddBankPayoutVars? _$v;

  String? _countryCode;
  String? get countryCode => _$this._countryCode;
  set countryCode(String? countryCode) => _$this._countryCode = countryCode;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  String? _accountHolderName;
  String? get accountHolderName => _$this._accountHolderName;
  set accountHolderName(String? accountHolderName) =>
      _$this._accountHolderName = accountHolderName;

  String? _bankName;
  String? get bankName => _$this._bankName;
  set bankName(String? bankName) => _$this._bankName = bankName;

  String? _bankCode;
  String? get bankCode => _$this._bankCode;
  set bankCode(String? bankCode) => _$this._bankCode = bankCode;

  String? _branchCode;
  String? get branchCode => _$this._branchCode;
  set branchCode(String? branchCode) => _$this._branchCode = branchCode;

  String? _accountNumber;
  String? get accountNumber => _$this._accountNumber;
  set accountNumber(String? accountNumber) =>
      _$this._accountNumber = accountNumber;

  String? _ribKey;
  String? get ribKey => _$this._ribKey;
  set ribKey(String? ribKey) => _$this._ribKey = ribKey;

  String? _iban;
  String? get iban => _$this._iban;
  set iban(String? iban) => _$this._iban = iban;

  String? _bicSwift;
  String? get bicSwift => _$this._bicSwift;
  set bicSwift(String? bicSwift) => _$this._bicSwift = bicSwift;

  String? _bankAddress;
  String? get bankAddress => _$this._bankAddress;
  set bankAddress(String? bankAddress) => _$this._bankAddress = bankAddress;

  GaddBankPayoutVarsBuilder();

  GaddBankPayoutVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _countryCode = $v.countryCode;
      _currency = $v.currency;
      _accountHolderName = $v.accountHolderName;
      _bankName = $v.bankName;
      _bankCode = $v.bankCode;
      _branchCode = $v.branchCode;
      _accountNumber = $v.accountNumber;
      _ribKey = $v.ribKey;
      _iban = $v.iban;
      _bicSwift = $v.bicSwift;
      _bankAddress = $v.bankAddress;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GaddBankPayoutVars other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$GaddBankPayoutVars;
  }

  @override
  void update(void Function(GaddBankPayoutVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GaddBankPayoutVars build() => _build();

  _$GaddBankPayoutVars _build() {
    final _$result = _$v ??
        new _$GaddBankPayoutVars._(
            countryCode: BuiltValueNullFieldError.checkNotNull(
                countryCode, r'GaddBankPayoutVars', 'countryCode'),
            currency: BuiltValueNullFieldError.checkNotNull(
                currency, r'GaddBankPayoutVars', 'currency'),
            accountHolderName: BuiltValueNullFieldError.checkNotNull(
                accountHolderName, r'GaddBankPayoutVars', 'accountHolderName'),
            bankName: BuiltValueNullFieldError.checkNotNull(
                bankName, r'GaddBankPayoutVars', 'bankName'),
            bankCode: bankCode,
            branchCode: branchCode,
            accountNumber: accountNumber,
            ribKey: ribKey,
            iban: iban,
            bicSwift: bicSwift,
            bankAddress: bankAddress);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
