import 'dart:async';
import 'dart:io';
import 'package:dart_appwrite/dart_appwrite.dart';

// This Appwrite function will be triggered whenever a user is deleted
Future<dynamic> main(final context) async {
  // Initialize Appwrite client with admin privileges
  final client = Client()
      .setEndpoint(Platform.environment['APPWRITE_FUNCTION_API_ENDPOINT'] ?? '')
      .setProject(Platform.environment['APPWRITE_FUNCTION_PROJECT_ID'] ?? '')
      .setKey(context.req.headers['x-appwrite-key'] ?? '');

  final databases = Databases(client);

  try {
    // Get the user ID from the trigger event
    // When a user is deleted, the event contains the user ID
    final userId = context.req.bodyJson['\$id'];

    if (userId == null) {
      context.error('No user ID provided in the deletion event');
      return context.res.json({
        'success': false,
        'error': 'No user ID provided in the deletion event'
      });
    }

    context.log('Processing deletion for user ID: $userId');

    // 1. Delete user profile
    try {
      final profileDocs = await databases.listDocuments(
        databaseId: '689e339500081bcd7a32',
        collectionId: 'profile',
        queries: [Query.equal('user_id', userId)],
      );
      context.log('profileDocs: $profileDocs');
      if (profileDocs.total > 0) {
        for (final profile in profileDocs.documents) {
          await databases.deleteDocument(
            databaseId: '689e339500081bcd7a32',
            collectionId: 'profile',
            documentId: profile.$id,
          );
        }

        context.log(
            'Deleted ${profileDocs.total} profile documents for user: $userId');
      } else {
        context.log('No profile found for user: $userId');
      }
    } catch (e) {
      return context.error('Error deleting profile: $e');
    }

    context.log('Successfully completed cleanup for user: $userId');
    return context.res.json({
      'success': true,
      'message': 'User data cleanup completed successfully',
      'userId': userId,
    });
  } catch (e) {
    context.error('Unexpected error in delete profile function: $e');
    return context.res.json({
      'success': false,
      'error': 'Unexpected error: $e',
    });
  }
}
