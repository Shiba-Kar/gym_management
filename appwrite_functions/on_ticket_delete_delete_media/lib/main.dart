import 'dart:async';
import 'dart:io';
import 'package:dart_appwrite/dart_appwrite.dart';

// This Appwrite function will be executed when a service ticket is deleted
Future<dynamic> main(final context) async {
  // Initialize Appwrite client
  final client = Client()
      .setEndpoint(Platform.environment['APPWRITE_FUNCTION_API_ENDPOINT'] ?? '')
      .setProject(Platform.environment['APPWRITE_FUNCTION_PROJECT_ID'] ?? '')
      .setKey(context.req.headers['x-appwrite-key'] ?? '');

  final storage = Storage(client);

  // Storage bucket ID for media files
  const mediaBucketId = 'media_bucket';

  try {
    // Get the ticket ID and media IDs from the event data
    // For delete events, the document data is available in the event payload
    final ticketId = context.req.bodyJson['\$id'];
    final mediaIds = context.req.bodyJson['media'] as List<dynamic>?;

    if (ticketId == null) {
      context.error('No ticket ID provided in the deletion event');
      return context.res.json({
        'success': false,
        'error': 'No ticket ID provided in the deletion event'
      });
    }

    context.log('Processing ticket deletion for ticket ID: $ticketId');

    // Convert media IDs to List<String> and filter out empty values
    final mediaFileIds =
        mediaIds?.cast<String>().where((id) => id.isNotEmpty).toList() ?? [];

    context.log('Found ${mediaFileIds.length} media files to delete');

    // Delete each media file from storage
    int deletedCount = 0;
    for (final fileId in mediaFileIds) {
      try {
        // Delete from storage
        await storage.deleteFile(
          bucketId: mediaBucketId,
          fileId: fileId,
        );

        deletedCount++;
        context.log('Deleted file from storage: $fileId');
      } catch (e) {
        context.log('Failed to delete file from storage: $fileId, Error: $e');
        // Continue with other files even if one fails
      }
    }

    context.log(
        'Successfully deleted $deletedCount out of ${mediaFileIds.length} media files');

    return context.res.json({
      'success': true,
      'ticketId': ticketId,
      'deletedMediaCount': deletedCount,
      'totalMediaCount': mediaFileIds.length,
    });
  } catch (e) {
    context.error('Error processing ticket deletion: $e');
    return context.res.json({
      'success': false,
      'error': e.toString(),
    });
  }
}
