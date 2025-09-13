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

  try {
    context.log(context.req.bodyJson);
    final userId = context.req.bodyJson['user_id'];
    final phone = context.req.bodyJson['phone'];
    await users.updatePhone(userId: userId, number: "+91$phone");
    return context.res.json({
      'message': 'Phone number updated successfully',
    });
  } catch (e) {
    context.error('Could not update phone number: $e');
  }
  context.log('Phone number updated successfully');
  return context.res.json({
    'message': 'Phone number updated successfully',
  });
}
