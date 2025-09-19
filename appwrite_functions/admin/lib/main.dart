import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'package:dart_appwrite/dart_appwrite.dart';

Future<dynamic> main() async {
  final client = Client()
      .setEndpoint(Platform.environment['ENDPOINT']!)
      .setProject(Platform.environment['APPWRITE_FUNCTION_PROJECT_ID'])
      .setKey(Platform.environment['APPWRITE_API_KEY'])
      .setSelfSigned(status: false);

  final databases = Databases(client);
  final random = Random();

  // Database and collection IDs - update these with your actual IDs
  const String databaseId = '689e339500081bcd7a32';
  const String serviceTicketsCollectionId = 'service_tickets';

  // Sample data arrays
  final List<String> issueDescriptions = [
    'Equipment not starting properly',
    'Strange noise coming from machine',
    'Display screen is blank',
    'Equipment vibrating excessively',
    'Safety mechanism not working',
    'Equipment stops randomly during use',
    'Error code displayed on screen',
    'Equipment making grinding noise',
    'Power button not responding',
    'Equipment overheating',
    'Belt slipping or loose',
    'Equipment not maintaining proper speed',
    'Warning lights flashing',
    'Equipment making clicking sound',
    'Display showing incorrect readings',
    'Equipment not responding to controls',
    'Smoke coming from equipment',
    'Equipment making rattling noise',
    'Safety guard not functioning',
    'Equipment shutting down unexpectedly',
  ];

  final List<String> locations = [
    'Main Gym Floor - Cardio Section',
    'Weight Training Area - Free Weights',
    'Group Fitness Studio A',
    'Swimming Pool Area',
    'Locker Room - Men\'s',
    'Locker Room - Women\'s',
    'Reception Area',
    'Parking Garage - Level 2',
    'Outdoor Training Area',
    'Yoga Studio',
    'Spin Class Room',
    'CrossFit Box',
    'Sauna Room',
    'Steam Room',
    'Kids Play Area',
    'Cafeteria',
    'Office Area',
    'Storage Room',
    'Equipment Maintenance Room',
    'First Aid Station',
  ];

  final List<String> equipmentTypes = [
    'Treadmill',
    'Elliptical Machine',
    'Stationary Bike',
    'Rowing Machine',
    'Weight Bench',
    'Dumbbell Rack',
    'Cable Machine',
    'Leg Press Machine',
    'Chest Press Machine',
    'Lat Pulldown Machine',
    'Shoulder Press Machine',
    'Leg Extension Machine',
    'Leg Curl Machine',
    'Hip Abductor Machine',
    'Calf Raise Machine',
    'Smith Machine',
    'Power Rack',
    'Kettlebell Set',
    'Resistance Bands',
    'Yoga Mats',
  ];

  final List<String> ticketStatuses = [
    'open',
    'in_progress',
    'pending_parts',
    'pending_customer',
    'completed',
    'cancelled',
  ];

  final List<String> ticketPriorities = [
    'low',
    'medium',
    'high',
    'urgent',
  ];

  // Predefined user IDs for ticket generation
  final List<String> customerIds = [
    '68c67874ed9ab0e67516', // Specific user you mentioned
    'customer_001',
    'customer_002',
    'customer_003',
    'customer_004',
    'customer_005',
    'customer_006',
    'customer_007',
  ];

  final List<String> technicianIds = [
    'tech_001',
    'tech_002',
    'tech_003',
    'tech_004',
  ];

  try {
    print('🎫 Starting sample ticket generation...');
    print('👥 Using predefined customer IDs: ${customerIds.length} customers');
    print(
        '🔧 Using predefined technician IDs: ${technicianIds.length} technicians');

    // Generate random tickets
    const int ticketCount = 20;
    List<String> createdTicketIds = [];
    print('🎫 Generating $ticketCount random tickets...');

    // First, create a special ticket for user 68c67874ed9ab0e67516
    try {
      final now = DateTime.now();
      final timestamp = now.millisecondsSinceEpoch.toString().substring(8);
      final specialTicketNumber = 'TKT-SPECIAL-$timestamp-1';
      final technicianId = technicianIds[random.nextInt(technicianIds.length)];
      final ticketStatus =
          ticketStatuses[random.nextInt(ticketStatuses.length)];
      final priority =
          ticketPriorities[random.nextInt(ticketPriorities.length)];
      final issueDescription =
          issueDescriptions[random.nextInt(issueDescriptions.length)];
      final location = locations[random.nextInt(locations.length)];
      final equipmentType =
          equipmentTypes[random.nextInt(equipmentTypes.length)];

      final specialTicketData = {
        'ticket_number': specialTicketNumber,
        'customer_id': '68c67874ed9ab0e67516', // Specific user ID
        'assigned_technician_id': technicianId,
        'assigned_by_admin_id': null,
        'status': ticketStatus,
        'priority': priority,
        'issue_description': '$issueDescription - $equipmentType',
        'location': location,
        'scheduled_date':
            now.add(Duration(days: random.nextInt(30) + 1)).toIso8601String(),
        'media': <String>[],
      };

      final specialResult = await databases.createDocument(
        databaseId: databaseId,
        collectionId: serviceTicketsCollectionId,
        documentId: ID.unique(),
        data: specialTicketData,
      );

      createdTicketIds.add(specialResult.$id);
      print(
          '🎯 Created special ticket for user 68c67874ed9ab0e67516: $specialTicketNumber ($ticketStatus - $priority)');
    } catch (e) {
      print('❌ Error creating special ticket: $e');
    }

    for (int i = 0; i < ticketCount; i++) {
      try {
        // Select random customer and technician
        final customerId = customerIds[random.nextInt(customerIds.length)];
        final technicianId =
            technicianIds[random.nextInt(technicianIds.length)];

        // Generate random ticket data
        final ticketStatus =
            ticketStatuses[random.nextInt(ticketStatuses.length)];
        final priority =
            ticketPriorities[random.nextInt(ticketPriorities.length)];
        final issueDescription =
            issueDescriptions[random.nextInt(issueDescriptions.length)];
        final location = locations[random.nextInt(locations.length)];
        final equipmentType =
            equipmentTypes[random.nextInt(equipmentTypes.length)];

        // Generate ticket number
        final now = DateTime.now();
        final timestamp = now.millisecondsSinceEpoch.toString().substring(8);
        final ticketNumber = 'TKT-$timestamp-${i + 1}';

        // Equipment type is used in issue description

        // Generate scheduled date (70% chance)
        String? scheduledDate;
        if (random.nextDouble() < 0.7) {
          final daysFromNow = random.nextInt(30) + 1;
          final scheduledDateTime = now.add(Duration(days: daysFromNow));
          scheduledDate = scheduledDateTime.toIso8601String();
        }

        // Create ticket data - matching exact schema requirements
        final ticketData = {
          'ticket_number': ticketNumber, // required string
          'customer_id': customerId, // required string
          'assigned_technician_id': technicianId, // string (optional)
          'assigned_by_admin_id': null, // string (optional)
          'status': ticketStatus, // required enum
          'priority': priority, // required enum
          'issue_description':
              '$issueDescription - $equipmentType', // required string
          'location': location, // string (optional)
          'scheduled_date': scheduledDate, // datetime (optional)
          'media': <String>[], // array (optional)
        };

        final result = await databases.createDocument(
          databaseId: databaseId,
          collectionId: serviceTicketsCollectionId,
          documentId: ID.unique(),
          data: ticketData,
        );

        createdTicketIds.add(result.$id);
        print(
            '✅ Created ticket ${i + 1}/$ticketCount: $ticketNumber ($ticketStatus - $priority)');

        // Add small delay to avoid rate limiting
        await Future.delayed(Duration(milliseconds: 100));
      } catch (e) {
        print('❌ Error creating ticket ${i + 1}: $e');
      }
    }

    print('\n🎉 Sample ticket generation completed!');
    print('📊 Summary:');
    print('   👥 Customer IDs used: ${customerIds.length}');
    print('   🔧 Technician IDs used: ${technicianIds.length}');
    print('   🎫 Tickets created: ${createdTicketIds.length}');
    print('\n📋 Sample ticket IDs:');
    for (int i = 0; i < createdTicketIds.length && i < 5; i++) {
      print('   ${i + 1}. ${createdTicketIds[i]}');
    }
    if (createdTicketIds.length > 5) {
      print('   ... and ${createdTicketIds.length - 5} more');
    }
  } catch (e) {
    print('❌ Error during sample data generation: $e');
  }

  print('\n🏁 Process completed. Exiting...');
  exit(0);
}
