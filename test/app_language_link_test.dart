import 'dart:async';
import 'dart:ui' show Locale;

import 'package:ferry/ferry.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
// ignore: depend_on_referenced_packages
import 'package:gql_exec/gql_exec.dart' as exec;
import 'package:gql_http_link/gql_http_link.dart';
import 'package:gozy/config/client.dart';
import 'package:gql/language.dart' show parseString;

void main() {
  test('every request carries the app language and keeps the other headers', () async {
    Get.locale = const Locale('fr');
    exec.Request? seen;
    final terminal = Link.function((request, [forward]) {
      seen = request;
      return Stream.value(const exec.Response(data: {}, response: {}));
    });
    final request = exec.Request(
      operation: exec.Operation(document: parseString('query q { a }')),
      context: const exec.Context().withEntry(const HttpLinkHeaders(headers: {'auth': 't'})),
    );
    await Link.from([appLanguageLink, terminal]).request(request).first;
    final headers = seen!.context.entry<HttpLinkHeaders>()!.headers;
    expect(headers['x-app-language'], 'fr');
    expect(headers['auth'], 't');
  });
}
