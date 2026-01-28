# 📋 BrainByte API Contracts

## Base URL
```
Production: https://api.brainbyte.ai/v1
Staging: https://staging-api.brainbyte.ai/v1
```

## Authentication
All requests require JWT Bearer token:
```
Authorization: Bearer <jwt_token>
```

---

## 1. Authentication Endpoints

### POST /auth/anonymous
Create anonymous user and get tokens.

**Request:**
```json
{
  "device_fingerprint": "sha256-hash-of-device-info",
  "app_version": "1.0.0",
  "platform": "android|ios|web"
}
```

**Response (201):**
```json
{
  "user_id": "uuid-v4",
  "access_token": "jwt-token",
  "refresh_token": "refresh-token",
  "expires_in": 3600
}
```

### POST /auth/refresh
Refresh access token.

**Request:**
```json
{
  "refresh_token": "refresh-token"
}
```

---

## 2. User Endpoints

### GET /users/me
Get current user profile.

**Response (200):**
```json
{
  "id": "uuid",
  "age_group": "13-17|18-21|22-25",
  "consent_given": true,
  "created_at": "2026-01-27T00:00:00Z",
  "preferences": {
    "language": "en",
    "notifications_enabled": true,
    "check_in_frequency": "daily"
  }
}
```

### PATCH /users/me
Update user preferences.

---

## 3. Check-in Endpoints

### POST /check-ins
Start a new check-in session.

**Request:**
```json
{
  "type": "quick|detailed|crisis",
  "initial_mood": 5
}
```

**Response (201):**
```json
{
  "session_id": "uuid",
  "first_message": {
    "type": "assistant",
    "content": "Hi! How are you feeling today?",
    "options": [
      {"id": "good", "label": "Doing well"},
      {"id": "okay", "label": "Just okay"},
      {"id": "notgood", "label": "Not great"}
    ]
  }
}
```

### POST /check-ins/{session_id}/messages
Send message in check-in session.

**Request:**
```json
{
  "type": "text|option_select",
  "content": "I've been feeling stressed lately",
  "option_id": null
}
```

**Response (200):**
```json
{
  "message": {
    "type": "assistant",
    "content": "I hear you. Can you tell me more?",
    "sentiment_detected": "stressed",
    "follow_up_options": []
  },
  "session_state": {
    "progress": 0.4,
    "risk_level": "low",
    "crisis_detected": false
  }
}
```

### GET /check-ins/{session_id}/summary
Get check-in session summary.

**Response (200):**
```json
{
  "session_id": "uuid",
  "completed_at": "2026-01-27T12:00:00Z",
  "mwi_score": 32,
  "risk_level": "moderate",
  "key_themes": ["academic_stress", "sleep_issues"],
  "recommendations": [
    {
      "type": "coping_tool",
      "id": "breathing_exercise",
      "title": "4-7-8 Breathing"
    }
  ]
}
```

---

## 4. Mood Tracking Endpoints

### POST /moods
Log a mood entry.

**Request:**
```json
{
  "mood_score": 6,
  "emotions": ["anxious", "tired"],
  "notes": "Exam tomorrow",
  "context": "academic"
}
```

### GET /moods
Get mood history.

**Query Parameters:**
- `from_date`: Start date (ISO 8601)
- `to_date`: End date
- `limit`: Max results (default 30)

**Response (200):**
```json
{
  "entries": [
    {
      "id": "uuid",
      "mood_score": 6,
      "emotions": ["anxious"],
      "created_at": "2026-01-27T10:00:00Z"
    }
  ],
  "trends": {
    "average_mood": 5.8,
    "trend_direction": "declining",
    "dominant_emotions": ["anxious", "stressed"]
  }
}
```

---

## 5. Coping Toolkit Endpoints

### GET /toolkit
Get personalized coping tools.

**Response (200):**
```json
{
  "recommended": [
    {
      "id": "breathing_478",
      "title": "4-7-8 Breathing",
      "category": "breathing",
      "duration_minutes": 5,
      "effectiveness_rating": 4.2
    }
  ],
  "categories": [
    {"id": "breathing", "name": "Breathing Exercises"},
    {"id": "journaling", "name": "Journaling Prompts"},
    {"id": "sleep", "name": "Sleep Tips"}
  ]
}
```

### POST /toolkit/{tool_id}/complete
Mark tool as completed.

---

## 6. Crisis Endpoints

### GET /crisis/helplines
Get emergency helplines.

**Response (200):**
```json
{
  "helplines": [
    {
      "name": "iCall",
      "phone": "9152987821",
      "hours": "24/7",
      "languages": ["en", "hi"]
    },
    {
      "name": "Vandrevala Foundation",
      "phone": "1860-2662-345",
      "hours": "24/7"
    }
  ],
  "emergency": {
    "number": "112",
    "label": "Emergency Services"
  }
}
```

### POST /crisis/report
Report crisis event (internal logging).

---

## 7. Referrals Endpoints

### GET /referrals/resources
Get mental health resources.

**Query Parameters:**
- `location`: City/region
- `type`: counselor|ngo|hospital

---

## Error Responses

```json
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Invalid mood score",
    "details": {
      "field": "mood_score",
      "constraint": "Must be 1-10"
    }
  }
}
```

**Error Codes:**
- 400: Bad Request
- 401: Unauthorized
- 403: Forbidden
- 404: Not Found
- 429: Rate Limited
- 500: Internal Error
