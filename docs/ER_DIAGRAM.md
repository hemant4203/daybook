# ER Diagram

```mermaid
erDiagram
    USERS ||--o{ TASKS : owns
    USERS ||--o{ DAILY_LOGS : records
    USERS ||--o{ REFRESH_TOKENS : holds
    TASKS |o--o| TASKS : "carried from"

    USERS {
        uuid id PK
        string email UK
        string password_hash
        int threshold "70 to 80"
        string time_zone
        timestamp created_at
    }

    TASKS {
        uuid id PK
        uuid user_id FK
        date task_date
        string title
        boolean done
        uuid carried_from FK "nullable"
        string moved "CARRIED or DROPPED, nullable"
        boolean deleted
        timestamp updated_at
    }

    DAILY_LOGS {
        uuid id PK
        uuid user_id FK
        date log_date
        decimal hours "0 to 24"
        timestamp updated_at
    }

    REFRESH_TOKENS {
        uuid id PK
        uuid user_id FK
        string token_hash
        timestamp expires_at
        boolean revoked
    }
```

## How to read it

- `||--o{` means "exactly one on the left, zero or many on the right". A user owns zero or more tasks.
- `TASKS |o--o| TASKS` is a table pointing at itself. A carried-over task remembers the original it came from.
- `UK` marks a unique column, so no two users share an email.
- Day completion percentage, streaks and heatmap data are not stored. They are calculated from tasks.
