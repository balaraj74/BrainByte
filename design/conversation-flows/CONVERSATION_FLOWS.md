# 💬 BrainByte Chatbot Conversation Flows

## Overview
BrainByte uses guided, empathetic conversations - not open-ended therapy.
All responses are bounded, safe, and designed for students aged 13-25.

---

## 1. Daily Check-In Flow

```
┌─────────────────────────────────────────────────────────────────┐
│                      DAILY CHECK-IN FLOW                        │
└─────────────────────────────────────────────────────────────────┘

[START]
    │
    ▼
┌─────────────────────────────────────────────────────────────────┐
│ 🤖 "Hey! How are you feeling right now?"                        │
│                                                                 │
│ [😊 Great] [😐 Okay] [😔 Not so good] [😢 Struggling]           │
└─────────────────────────────────────────────────────────────────┘
    │
    ├── Great ──────────▶ Positive Flow
    ├── Okay ───────────▶ Neutral Flow
    ├── Not so good ────▶ Support Flow
    └── Struggling ─────▶ Deep Support Flow

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

POSITIVE FLOW (Great):
┌─────────────────────────────────────────────────────────────────┐
│ 🤖 "That's wonderful to hear! 🌟 What's been going well?"       │
│                                                                 │
│ [Something good happened] [Just feeling positive] [Made progress]│
└─────────────────────────────────────────────────────────────────┘
    │
    ▼
┌─────────────────────────────────────────────────────────────────┐
│ 🤖 "Love that! Would you like to:"                              │
│                                                                 │
│ [Log this mood] [Share more] [End check-in]                     │
└─────────────────────────────────────────────────────────────────┘

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

SUPPORT FLOW (Not so good):
┌─────────────────────────────────────────────────────────────────┐
│ 🤖 "I'm sorry you're feeling that way. I'm here to listen.      │
│     What's been on your mind?"                                  │
│                                                                 │
│ [School/Exams] [Relationships] [Sleep/Energy] [Just stressed]  │
└─────────────────────────────────────────────────────────────────┘
    │
    ▼
┌─────────────────────────────────────────────────────────────────┐
│ 🤖 "That sounds challenging. On a scale of 1-10,                │
│     how manageable does it feel right now?"                     │
│                                                                 │
│ [Slider: 1 ──────────────────────────────────────────── 10]     │
└─────────────────────────────────────────────────────────────────┘
    │
    ├── Score 7-10 ─────▶ Light coping suggestion
    ├── Score 4-6 ──────▶ Moderate support + tools
    └── Score 1-3 ──────▶ Deeper support flow
```

---

## 2. Crisis Detection Flow

```
┌─────────────────────────────────────────────────────────────────┐
│                     CRISIS DETECTION FLOW                       │
└─────────────────────────────────────────────────────────────────┘

[TRIGGER DETECTED: Self-harm language, hopelessness, crisis keywords]
    │
    ▼
┌─────────────────────────────────────────────────────────────────┐
│ 🤖 "I want to make sure I understand you correctly.             │
│     Are you thinking about hurting yourself?"                   │
│                                                                 │
│ [No, I'm okay] [I'm having a hard time] [Yes]                   │
└─────────────────────────────────────────────────────────────────┘
    │
    ├── No, I'm okay ────▶ Return to support flow
    │
    ├── I'm having a hard time
    │         │
    │         ▼
    │   ┌─────────────────────────────────────────────────────────┐
    │   │ 🤖 "Thank you for sharing. You're not alone.            │
    │   │     Let's take a moment together."                      │
    │   │                                                         │
    │   │ [Show grounding exercise] [Show helplines]              │
    │   └─────────────────────────────────────────────────────────┘
    │
    └── Yes
          │
          ▼
    ┌─────────────────────────────────────────────────────────────┐
    │ ⚠️ AI CHAT PAUSED - SAFETY MODE ACTIVATED                   │
    │                                                             │
    │ 🤖 "I care about you and want to make sure you're safe.     │
    │     Please reach out to someone who can help right now."   │
    │                                                             │
    │ ┌─────────────────────────────────────────────────────────┐ │
    │ │ 📞 iCall: 9152987821                                    │ │
    │ │ 📞 Vandrevala Foundation: 1860-2662-345                 │ │
    │ │ 📞 Emergency: 112                                       │ │
    │ └─────────────────────────────────────────────────────────┘ │
    │                                                             │
    │ [Call Helpline] [Text Someone I Trust] [Grounding Exercise] │
    └─────────────────────────────────────────────────────────────┘
```

---

## 3. PHQ-9 Inspired Screening Flow

```
┌─────────────────────────────────────────────────────────────────┐
│                  PHQ-9 INSPIRED SCREENING                       │
└─────────────────────────────────────────────────────────────────┘

[START - User opted for detailed check-in]
    │
    ▼
┌─────────────────────────────────────────────────────────────────┐
│ 🤖 "I'd like to understand how you've been feeling lately.      │
│     Over the past 2 weeks, how often have you felt little       │
│     interest or pleasure in doing things?"                      │
│                                                                 │
│ [Not at all] [Several days] [More than half] [Nearly every day] │
│    (0)          (1)            (2)              (3)             │
└─────────────────────────────────────────────────────────────────┘
    │
    ▼
┌─────────────────────────────────────────────────────────────────┐
│ 🤖 "And how often have you felt down, sad, or hopeless?"        │
│                                                                 │
│ [Not at all] [Several days] [More than half] [Nearly every day] │
└─────────────────────────────────────────────────────────────────┘
    │
    ▼
[Continue through adapted questions...]
    │
    ▼
┌─────────────────────────────────────────────────────────────────┐
│ 🤖 "Thank you for sharing. Based on what you've told me:        │
│                                                                 │
│     Your well-being score suggests you might benefit from       │
│     some additional support. Here are some things that          │
│     might help..."                                              │
│                                                                 │
│ [View Recommendations] [Talk to Someone] [Try a Coping Tool]    │
└─────────────────────────────────────────────────────────────────┘
```

---

## 4. Academic Stress Flow

```
┌─────────────────────────────────────────────────────────────────┐
│                   ACADEMIC STRESS FLOW                          │
└─────────────────────────────────────────────────────────────────┘

[START - Exam season or user mentions exams]
    │
    ▼
┌─────────────────────────────────────────────────────────────────┐
│ 🤖 "Exam time can be intense! How are you managing the          │
│     revision workload?"                                         │
│                                                                 │
│ [Feeling prepared] [A bit overwhelmed] [Very stressed]          │
└─────────────────────────────────────────────────────────────────┘
    │
    ├── Very stressed ──▶
    │         │
    │         ▼
    │   ┌─────────────────────────────────────────────────────────┐
    │   │ 🤖 "I hear you. Let's break this down together.         │
    │   │     Which part feels most overwhelming?"                │
    │   │                                                         │
    │   │ [Too much to study] [Can't focus] [Not sleeping well]   │
    │   └─────────────────────────────────────────────────────────┘
    │         │
    │         ├── Too much ──▶ Study planning tips
    │         ├── Can't focus ──▶ Focus techniques
    │         └── Sleep ──▶ Sleep hygiene tips
    │
    ▼
┌─────────────────────────────────────────────────────────────────┐
│ 🤖 "Would you like to try a quick focus reset?                  │
│     It's just 2 minutes."                                       │
│                                                                 │
│ [Yes, let's do it] [Maybe later] [Show me study tips]           │
└─────────────────────────────────────────────────────────────────┘
```

---

## 5. Response Templates

### Empathetic Acknowledgments
```
- "That sounds really difficult. Thank you for sharing."
- "I hear you. It's okay to feel this way."
- "That takes courage to share. I'm glad you told me."
- "You're not alone in feeling this way."
```

### Transition to Coping
```
- "Would you like to try something that might help?"
- "Let's take a moment together. Are you ready?"
- "Here's something that's helped others in similar situations."
```

### Closing Positive
```
- "Remember, it's okay to take things one step at a time."
- "I'm here whenever you need to talk."
- "You've done well today. Take care of yourself."
```

---

## 6. Conversation Rules

1. **Never diagnose**: Use "indicators" not "conditions"
2. **Always validate**: Acknowledge feelings before moving forward
3. **Bounded responses**: Max 2-3 sentences per message
4. **Options when stuck**: Always provide actionable options
5. **Safety first**: Any crisis language triggers safety flow
6. **No medical advice**: Only coping strategies
7. **Human escalation**: Recommend professional help for high risk
