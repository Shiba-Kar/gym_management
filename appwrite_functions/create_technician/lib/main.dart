import 'dart:async';
import 'dart:io';
import 'package:dart_appwrite/dart_appwrite.dart';

// This Appwrite function will be executed every time your function is triggered
Future<dynamic> main(final context) async {
  // You can use the Appwrite SDK to interact with other services
  // For this example, we're using the Users service
  final client = Client()
      .setEndpoint(Platform.environment['APPWRITE_FUNCTION_API_ENDPOINT'] ?? '')
      .setProject(Platform.environment['APPWRITE_FUNCTION_PROJECT_ID'] ?? '')
      .setKey(context.req.headers['x-appwrite-key'] ?? '');
  final users = Users(client);
  final databases = Databases(client);
  try {
    final req = context.req.bodyJson;
    final user = await users.create(
      userId: ID.unique(),
      name: req['name'],
      email: req['email'],
      password: req['password'],
    );
    await users.updateLabels(userId: user.$id, labels: ['TECHNICIAN']);
    await databases.createDocument(
      databaseId: '689e339500081bcd7a32',
      collectionId: 'profile',
      documentId: ID.unique(),
      permissions: [
        Permission.update(Role.user(user.$id)),
        Permission.delete(Role.user(user.$id)),
      ],
      data: {
        'user_id': user.$id,
        'role': 'TECHNICIAN',
        'email': req['email'],
        'name': req['name'],
      },
    );
  } catch (e) {
    context.log('Error creating technician ${e.toString()}');
    return context.res.json({'error': e.toString()});
  }
  context.log('Technician created successfully');
  return context.res.json({
    'success': 'true',
  });
}
