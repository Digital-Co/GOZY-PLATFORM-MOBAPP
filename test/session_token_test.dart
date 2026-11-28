import 'package:ferry/ferry.dart' hide Response;
import 'package:flutter_test/flutter_test.dart';
// ignore: depend_on_referenced_packages
import 'package:gql_exec/gql_exec.dart' show Response;
import 'package:gozy/config/client.dart';

ServerException _server(Map<String, dynamic> body) => ServerException(
    parsedResponse: Response(data: null, response: body));

void main() {
  test('expired or invalid token answer of the API auth middleware', () {
    expect(isRejectedSessionToken(_server({'status': 400, 'errorMessage': 'Invalid authentication token provided.'})), isTrue);
  });

  test('other failures are not a rejected session', () {
    expect(isRejectedSessionToken(null), isFalse);
    expect(isRejectedSessionToken(Exception('offline')), isFalse);
    expect(isRejectedSessionToken(_server({'status': 500, 'errorMessage': 'x'})), isFalse);
    expect(isRejectedSessionToken(_server({'status': 400})), isFalse);
    expect(isRejectedSessionToken(_server({'status': 400, 'errorMessage': 'x', 'data': {'a': 1}})), isFalse);
  });
}
