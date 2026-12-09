# ER-diagram

```mermaid
erDiagram
    users ||--o{ assignments : "tildeles"
    users |o--o{ assignments : "har vasket"
    rooms ||--o{ assignments : "har"
    users {
        int id PK
        varchar name
        varchar username
        varchar password_hash
        enum role
        boolean active
    }
    rooms {
        int id PK
        varchar name
        varchar location
        int frequency_days
    }
    assignments {
        int id PK
        int room_id FK
        int user_id FK
        date assigned_date
        datetime cleaned_at "kan være tom"
        int cleaned_by FK "kan være tom"
        varchar deviation "kan være tom"
    }
```