# Sample Ticket Generator

This Appwrite function generates realistic sample ticket data for a gym management system. It creates service tickets using predefined user IDs without creating user profiles.

## What It Does

The `main.dart` file will automatically:

1. **Use 8 Predefined Customer IDs** (including your specific user 68c67874ed9ab0e67516)
2. **Use 4 Predefined Technician IDs** for ticket assignments
3. **Generate 21 Random Service Tickets** with:
   - Random equipment issues (20+ different problems)
   - Various gym locations (20+ different areas)
   - Random ticket statuses (open, in_progress, completed, etc.)
   - Random priority levels (low, medium, high, urgent)
   - Random equipment types (treadmills, weights, etc.)
   - Scheduled dates (70% of tickets get future dates)
   - 1 special ticket for user 68c67874ed9ab0e67516

## Database Structure

### Service Tickets Collection (`service_tickets`)
```json
{
  "ticket_number": "TKT-1234567890-1", // required string
  "customer_id": "customer-user-id", // required string
  "assigned_technician_id": "technician-user-id", // string (optional)
  "assigned_by_admin_id": null, // string (optional)
  "status": "open|in_progress|pending_parts|pending_customer|completed|cancelled", // required enum
  "priority": "low|medium|high|urgent", // required enum
  "issue_description": "Equipment not starting properly - Treadmill", // required string
  "location": "Main Gym Floor - Cardio Section", // string (optional)
  "scheduled_date": "ISO8601", // datetime (optional)
  "media": [] // array (optional)
}
```

## Configuration

Update these constants in `main.dart` with your actual database IDs:

```dart
const String databaseId = '689e339500081bcd7a32'; // Your database ID
const String serviceTicketsCollectionId = 'service_tickets';
```

## Predefined User IDs

The function uses these predefined user IDs:

### Customer IDs:
- `68c67874ed9ab0e67516` (your specific user)
- `customer_001`, `customer_002`, `customer_003`, `customer_004`
- `customer_005`, `customer_006`, `customer_007`

### Technician IDs:
- `tech_001`, `tech_002`, `tech_003`, `tech_004`

## Usage

### Deploy as Appwrite Function

1. Deploy this as an Appwrite function
2. Set the required environment variables:
   - `ENDPOINT`: Your Appwrite endpoint
   - `APPWRITE_FUNCTION_PROJECT_ID`: Your project ID
   - `APPWRITE_API_KEY`: Your API key

3. Execute the function - it will automatically generate all sample data

### Local Testing

```bash
# Set environment variables
export ENDPOINT="https://cloud.appwrite.io/v1"
export APPWRITE_FUNCTION_PROJECT_ID="your-project-id"
export APPWRITE_API_KEY="your-api-key"

# Run the function
dart run lib/main.dart
```

## Sample Generated Data

### Predefined User IDs Used
- **Customer IDs**: 68c67874ed9ab0e67516, customer_001-007
- **Technician IDs**: tech_001, tech_002, tech_003, tech_004

### Sample Ticket Examples
- **TKT-1234567890-1**: Equipment not starting properly - Treadmill (open, medium)
- **TKT-1234567890-2**: Strange noise coming from machine - Weight Bench (in_progress, high)
- **TKT-1234567890-3**: Display screen is blank - Elliptical Machine (completed, low)
- **TKT-SPECIAL-1234567890-1**: Special ticket for user 68c67874ed9ab0e67516

## Features

- **Ticket-Only Generation**: Creates only service tickets, no user profiles
- **Predefined User IDs**: Uses existing user IDs without creating new profiles
- **Realistic Data**: 20+ issue descriptions, locations, and equipment types
- **Random Assignment**: Customers and technicians are randomly assigned to tickets
- **Status Variety**: Tickets get random statuses and priorities
- **Scheduled Dates**: 70% of tickets get future scheduled dates
- **Special User Ticket**: Creates one ticket specifically for user 68c67874ed9ab0e67516
- **Error Handling**: Continues processing even if individual records fail
- **Progress Logging**: Shows detailed progress during generation
- **Rate Limiting**: Includes small delays to avoid API rate limits

## Output

The function will display:
- ✅ Success messages for each created ticket
- ❌ Error messages for any failures
- 📊 Final summary with ticket counts
- 📋 Sample ticket IDs for verification
- 🎯 Special ticket creation for user 68c67874ed9ab0e67516

## Notes

- **No User Creation**: Only creates tickets, assumes user profiles already exist
- **Predefined IDs**: Uses hardcoded customer and technician IDs
- **Schema Compliant**: All tickets match your exact database schema
- **Special User**: Always creates one ticket for user 68c67874ed9ab0e67516
- **Error Handling**: Continues processing even if individual tickets fail
- **Progress Logging**: Shows real-time progress during generation
- **Rate Limiting**: Includes delays to avoid API rate limits