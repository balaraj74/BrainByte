# 🗃️ BrainByte Database Schema

## Overview
PostgreSQL 15 with field-level encryption for sensitive data.

---

## Entity Relationship Diagram

```
┌─────────────┐     ┌─────────────────┐     ┌──────────────────┐
│   users     │     │ check_in_sessions│     │ check_in_messages│
├─────────────┤     ├─────────────────┤     ├──────────────────┤
│ id (PK)     │────▶│ user_id (FK)    │────▶│ session_id (FK)  │
│ device_hash │     │ id (PK)         │     │ id (PK)          │
│ age_group   │     │ type            │     │ role             │
│ created_at  │     │ mwi_score       │     │ content_encrypted│
└─────────────┘     │ risk_level      │     │ sentiment        │
                    │ completed_at    │     │ created_at       │
                    └─────────────────┘     └──────────────────┘
        │
        ▼
┌─────────────────┐     ┌─────────────────┐     ┌──────────────────┐
│  mood_entries   │     │ crisis_events   │     │   audit_logs     │
├─────────────────┤     ├─────────────────┤     ├──────────────────┤
│ id (PK)         │     │ id (PK)         │     │ id (PK)          │
│ user_id (FK)    │     │ user_id (FK)    │     │ user_id (FK)     │
│ mood_score      │     │ session_id (FK) │     │ action           │
│ emotions[]      │     │ severity        │     │ resource         │
│ context         │     │ trigger_text_enc│     │ ip_hash          │
│ created_at      │     │ actions_taken   │     │ created_at       │
└─────────────────┘     │ created_at      │     └──────────────────┘
                        └─────────────────┘
```

---

## Table Definitions

### 1. users
```sql
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    device_hash VARCHAR(64) UNIQUE NOT NULL,
    age_group VARCHAR(10) CHECK (age_group IN ('13-17', '18-21', '22-25')),
    consent_version VARCHAR(10) NOT NULL,
    consent_given_at TIMESTAMPTZ NOT NULL,
    language VARCHAR(5) DEFAULT 'en',
    notifications_enabled BOOLEAN DEFAULT true,
    check_in_frequency VARCHAR(20) DEFAULT 'daily',
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_users_device_hash ON users(device_hash);
CREATE INDEX idx_users_created_at ON users(created_at);
```

### 2. check_in_sessions
```sql
CREATE TABLE check_in_sessions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id),
    type VARCHAR(20) CHECK (type IN ('quick', 'detailed', 'crisis')),
    status VARCHAR(20) DEFAULT 'active',
    mwi_score INTEGER CHECK (mwi_score BETWEEN 0 AND 100),
    risk_level VARCHAR(20),
    key_themes TEXT[],
    started_at TIMESTAMPTZ DEFAULT NOW(),
    completed_at TIMESTAMPTZ,
    expires_at TIMESTAMPTZ DEFAULT NOW() + INTERVAL '24 hours'
);

CREATE INDEX idx_sessions_user ON check_in_sessions(user_id);
CREATE INDEX idx_sessions_status ON check_in_sessions(status);
```

### 3. check_in_messages
```sql
CREATE TABLE check_in_messages (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    session_id UUID NOT NULL REFERENCES check_in_sessions(id),
    role VARCHAR(10) CHECK (role IN ('user', 'assistant')),
    content_encrypted BYTEA NOT NULL, -- AES-256 encrypted
    sentiment VARCHAR(30),
    emotion_scores JSONB,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_messages_session ON check_in_messages(session_id);
```

### 4. mood_entries
```sql
CREATE TABLE mood_entries (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id),
    mood_score INTEGER NOT NULL CHECK (mood_score BETWEEN 1 AND 10),
    emotions TEXT[] NOT NULL,
    notes_encrypted BYTEA,
    context VARCHAR(50),
    logged_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_mood_user_date ON mood_entries(user_id, logged_at);
```

### 5. crisis_events
```sql
CREATE TABLE crisis_events (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id),
    session_id UUID REFERENCES check_in_sessions(id),
    severity INTEGER NOT NULL CHECK (severity BETWEEN 1 AND 4),
    trigger_keywords TEXT[],
    trigger_text_encrypted BYTEA,
    actions_taken JSONB NOT NULL,
    resolved_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_crisis_severity ON crisis_events(severity);
```

### 6. coping_tool_usage
```sql
CREATE TABLE coping_tool_usage (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id),
    tool_id VARCHAR(50) NOT NULL,
    completed BOOLEAN DEFAULT false,
    effectiveness_rating INTEGER,
    used_at TIMESTAMPTZ DEFAULT NOW()
);
```

### 7. audit_logs
```sql
CREATE TABLE audit_logs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(id),
    action VARCHAR(50) NOT NULL,
    resource VARCHAR(100) NOT NULL,
    ip_hash VARCHAR(64),
    user_agent_hash VARCHAR(64),
    metadata JSONB,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Partition by date for performance
CREATE INDEX idx_audit_created ON audit_logs(created_at);
```

---

## Data Retention Policy

| Data Type | Retention | Auto-Delete |
|-----------|-----------|-------------|
| Chat messages | 30 days | Yes |
| Mood entries | 1 year | Optional |
| Crisis events | 90 days | Yes |
| Audit logs | 2 years | Yes |
| User profile | Until deleted | On request |

---

## Encryption

- **At Rest**: PostgreSQL TDE (Transparent Data Encryption)
- **Field Level**: AES-256-GCM for `*_encrypted` columns
- **Key Management**: AWS KMS / HashiCorp Vault
