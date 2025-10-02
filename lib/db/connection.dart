import 'package:postgres/postgres.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

PostgreSQLConnection createConnection() {
  final host = dotenv.env['DB_HOST'] ?? '';
  final port = int.tryParse(dotenv.env['DB_PORT'] ?? '5432') ?? 5432;
  final db = dotenv.env['DB_NAME'] ?? '';
  final user = dotenv.env['DB_USER'] ?? '';
  final password = dotenv.env['DB_PASSWORD'] ?? '';
  final useSSL = (dotenv.env['DB_USE_SSL'] ?? 'true').toLowerCase() == 'true';
  return PostgreSQLConnection(host, port, db,
      username: user, password: password, useSSL: useSSL);
}
