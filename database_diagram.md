# Database Diagram: Gym Equipment Service Management

## Entity Relationship Diagram

```mermaid
erDiagram
    direction TB
    USERS {
        uuid id PK ""  
        string email UK ""  
        string password_hash  ""  
        enum role  ""  
        string first_name  ""  
        string last_name  ""  
        string phone  ""  
        timestamp created_at  ""  
        timestamp updated_at  ""  
    }

    ADMIN {
        uuid id PK, FK "References USERS(id)"
    }

    CUSTOMERS {
        uuid id PK ""  
        uuid user_id FK ""  
        string company_name  ""  
        text address  ""  
        string city  ""  
        string state  ""  
        string zip_code  ""  
        timestamp created_at  ""  
    }

    TECHNICIANS {
        uuid id PK ""  
        uuid user_id FK ""  
        array skills  ""  
        array service_regions  ""  
        decimal hourly_rate  ""  
        boolean is_available  ""  
        timestamp created_at  ""  
    }

    SERVICE_TICKETS {
        uuid id PK ""  
        string ticket_number UK ""  
        uuid equipment_id FK ""  
        uuid customer_id FK ""  
        uuid assigned_technician_id FK ""  
        uuid assigned_by_admin_id FK ""  
        enum status  ""  
        enum priority  ""  
        text issue_description  ""  
        text location  ""  
        timestamp scheduled_date  ""  
        timestamp created_at  ""  
        timestamp updated_at  ""  
    }

    TICKET_MEDIA {
        uuid id PK ""  
        uuid ticket_id FK ""  
        string file_url  ""  
        string file_type  ""  
        uuid uploaded_by FK ""  
        timestamp created_at  ""  
    }

    WORK_LOGS {
        uuid id PK ""  
        uuid ticket_id FK ""  
        uuid technician_id FK ""  
        enum action  ""  
        text notes  ""  
        timestamp check_in_time  ""  
        timestamp check_out_time  ""  
        timestamp created_at  ""  
    }

    NOTIFICATIONS {
        uuid id PK ""  
        uuid user_id FK ""  
        uuid ticket_id FK ""  
        enum type  ""  
        text message  ""  
        boolean is_read  ""  
        timestamp sent_at  ""  
    }

    USERS ||--o{ ADMIN : "is"
    USERS ||--o{ CUSTOMERS : "has"
    USERS ||--o{ TECHNICIANS : "has"
    USERS ||--o{ TICKET_MEDIA : "uploads"
    USERS ||--o{ NOTIFICATIONS : "receives"
    CUSTOMERS ||--o{ SERVICE_TICKETS : "requests"
    TECHNICIANS ||--o{ SERVICE_TICKETS : "assigned_to"
    TECHNICIANS ||--o{ WORK_LOGS : "performs"
    SERVICE_TICKETS ||--o{ TICKET_MEDIA : "contains"
    SERVICE_TICKETS ||--o{ WORK_LOGS : "tracks"
    SERVICE_TICKETS ||--o{ NOTIFICATIONS : "triggers"
    ADMIN ||--o{ SERVICE_TICKETS : "assigns"

```