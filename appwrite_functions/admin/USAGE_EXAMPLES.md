# Usage Examples for Sample Ticket Generator

## Generate Tickets for Specific User ID: 68c67874ed9ab0e67516

### Option 1: Using the Appwrite Function

Deploy `generate_tickets_for_user.dart` as an Appwrite function and call it with:

```json
{
  "count": 5,
  "customer_id": "68c67874ed9ab0e67516",
  "clear_existing": false
}
```

### Option 2: Using the General Function

Deploy `generate_tickets.dart` as an Appwrite function and call it with:

```json
{
  "count": 10,
  "customer_id": "68c67874ed9ab0e67516",
  "use_existing_customers": false,
  "use_existing_technicians": true,
  "clear_existing": false
}
```

### Option 3: Local Testing

Run the test script locally:

```bash
# Set your Appwrite credentials
export APPWRITE_ENDPOINT="https://cloud.appwrite.io/v1"
export APPWRITE_PROJECT_ID="your-project-id"
export APPWRITE_API_KEY="your-api-key"

# Run the test script
dart run lib/test_user_tickets.dart
```

## What Will Be Generated

For user ID `68c67874ed9ab0e67516`, the system will:

1. **Look up the customer** in the profiles collection
2. **Create realistic service tickets** with:
   - Random equipment issues (treadmill problems, weight machine malfunctions, etc.)
   - Various gym locations (cardio section, weight area, etc.)
   - Different priority levels (LOW, MEDIUM, HIGH, URGENT)
   - Random ticket statuses (OPEN, IN_PROGRESS, COMPLETED, etc.)
   - Scheduled dates (70% of tickets get future dates)

## Sample Generated Ticket

```json
{
  "ticket_number": "TKT-1234567890-1",
  "equipment_id": "EQ-TREADMILL-1234567890-1234",
  "customer_id": "68c67874ed9ab0e67516",
  "assigned_technician_id": "technician-user-id",
  "status": "OPEN",
  "priority": "MEDIUM",
  "issue_description": "Equipment not starting properly - Treadmill",
  "location": "Main Gym Floor - Cardio Section",
  "scheduled_date": "2024-01-15T10:00:00.000Z",
  "media": [],
  "created_at": "2024-01-01T12:00:00.000Z",
  "updated_at": "2024-01-01T12:00:00.000Z"
}
```

## Error Handling

If the user ID `68c67874ed9ab0e67516` is not found:
- The system will log an error
- Fall back to creating sample customers
- Continue with ticket generation using the sample data

## Database Requirements

Make sure your Appwrite database has:

1. **Profiles Collection** with documents containing:
   - `user_id`: "68c67874ed9ab0e67516"
   - `role`: "CUSTOMER"
   - `name`, `email`, `phone`, etc.

2. **Service Tickets Collection** (will be created automatically)

## Quick Test

To quickly test with the specific user ID:

```bash
dart run lib/test_user_tickets.dart
```

This will generate 5 tickets for user `68c67874ed9ab0e67516` and display the results.
