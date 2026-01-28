# 📱 BrainByte Mobile UI Wireframes

## Overview

This document showcases the mobile UI design for the BrainByte mental health support application. The design follows a calming dark theme with purple accents, optimized for accessibility and emotional safety.

---

## Design System

### Color Palette

| Color | Hex | Usage |
|-------|-----|-------|
| Background Dark | #0D0D1A | Main background |
| Background Card | #1A1A2E | Card backgrounds |
| Primary Purple | #7C4DFF | Primary actions, highlights |
| Primary Light | #B388FF | Accents, gradients |
| Accent Teal | #00BFA5 | Success states |
| Text Primary | #FFFFFF | Main text |
| Text Secondary | #B0B0C0 | Descriptions |
| Text Muted | #6B6B80 | Hints, labels |

### Mood Colors

| Mood | Color | Hex |
|------|-------|-----|
| Excellent | Green | #00E676 |
| Good | Light Green | #69F0AE |
| Okay | Yellow | #FFD54F |
| Low | Orange | #FF8A65 |
| Bad | Red | #FF5252 |

### Typography

- **Font Family**: Inter
- **Heading Large**: 32px, Bold
- **Heading Medium**: 24px, SemiBold
- **Heading Small**: 20px, SemiBold
- **Body Large**: 16px, Regular
- **Body Medium**: 14px, Regular
- **Body Small**: 12px, Regular

---

## Screen Wireframes

### 1. Splash Screen

![Splash Screen](./wireframes/01_splash_screen.png)

**Purpose**: Initial loading screen with branding

**Elements**:
- Glowing brain icon with purple gradient
- "BrainByte" app name
- "Your Mental Health Companion" tagline
- Calming dark gradient background

**Behavior**:
- Animates on load (fade + scale)
- Auto-navigates to Welcome or Home after 3 seconds

---

### 2. Welcome/Onboarding Screen

![Welcome Screen](./wireframes/02_welcome_screen.png)

**Purpose**: Introduce app features to new users

**Elements**:
- Skip button (top right)
- Central icon with glow effect
- Main heading + subtitle
- Description text
- Page indicator dots
- "Get Started" / "Next" button

**Slides**:
1. **Hey there!** - Welcome message
2. **AI-Powered Support** - Feature introduction
3. **100% Private** - Privacy assurance
4. **Not a Replacement** - Disclaimer

---

### 3. Home Dashboard

![Home Dashboard](./wireframes/03_home_screen.png)

**Purpose**: Main hub for all app features

**Sections**:
1. **Header**: Greeting + profile avatar
2. **Daily Check-in Card**: CTA to start AI chat
3. **Quick Mood Log**: 5 emoji buttons for fast logging
4. **Well-being Score**: MWI display with trends
5. **Quick Actions**: Breathing, Journal, History
6. **Toolkit Preview**: AI-recommended tools
7. **Crisis Help**: Always visible helpline link

**Bottom Navigation**:
- Home | Check-in | Toolkit | Insights

---

### 4. AI Check-in Chat

![Check-in Chat](./wireframes/04_checkin_chat_screen.png)

**Purpose**: Guided mental health check-in conversation

**Elements**:
- Progress bar (top)
- Close button
- Chat bubbles (assistant in dark, user in purple gradient)
- Brain avatar for assistant
- Quick reply option chips
- Text input with send button
- Typing indicator (animated dots)

**Conversation Flow**:
1. Initial mood question
2. Follow-up based on response
3. Stress/context questions
4. 1-10 manageability scale
5. Summary + recommendations

---

### 5. Mood Logging

![Mood Log](./wireframes/05_mood_log_screen.png)

**Purpose**: Log mood with emotions and notes

**Elements**:
- 5-point mood selector with emojis
- Emotion chip selection (multi-select)
- Optional note text field
- "Save Mood" button

**Emotions Available**:
- Anxious, Stressed, Sad, Angry, Tired
- Hopeful, Calm, Happy, Motivated, Grateful

---

### 6. Crisis Support Screen

**Purpose**: Immediate support during crisis moments

**Elements**:
- Calming heart animation
- "You are safe right now" message
- Interactive breathing circle
- Call Helpline button (red)
- Text Someone button (teal)
- 5-4-3-2-1 Grounding Exercise button

**Safety Features**:
- Accessible from any screen (emergency icon)
- No AI chat during crisis mode
- Direct helpline access

---

### 7. Helplines Screen

**Purpose**: Access emergency and support contacts

**Elements**:
- Encouraging message
- List of helplines with:
  - Name and hours
  - One-tap call button
  - Emergency highlighted
- Additional options (trusted adult, hospital)

---

### 8. Mood History

**Purpose**: View mood trends and insights

**Elements**:
- Weekly mood overview (7-day grid)
- Insights card with trends
- Recent mood entries list
- Charts and visualizations

---

### 9. Coping Toolkit

**Purpose**: Access AI-recommended coping tools

**Elements**:
- Recommended for You section
- Category filters (Breathing, Journaling, Sleep, Focus)
- Tool cards with play button
- Duration indicators

---

### 10. Profile/Settings

**Purpose**: Manage preferences and privacy

**Sections**:
- Profile card (anonymous user)
- Notification preferences
- Language settings
- Privacy & data options
- Delete data
- About section
- Disclaimer

---

## Accessibility Features

1. **Large touch targets** (44x44px minimum)
2. **High contrast text** (WCAG AA compliant)
3. **Screen reader support** with semantic labels
4. **Scalable text** (0.8x to 1.3x)
5. **Dark mode by default** (reduces eye strain)
6. **Emoji labels** with text descriptions
7. **Clear navigation** with bottom bar
8. **Skip animations** option

---

## Responsive Considerations

- **Portrait orientation** enforced
- **Safe area padding** for notches
- **Flexible layouts** for varying screen sizes
- **Minimum width**: 320px (iPhone SE)
- **Maximum content width**: 428px (iPhone Pro Max)

---

## Animation Guidelines

| Element | Animation | Duration |
|---------|-----------|----------|
| Screen transitions | Slide/Fade | 300-400ms |
| Button press | Scale down | 100ms |
| Mood selection | Scale + border | 200ms |
| Chat bubbles | Slide up + fade | 300ms |
| Breathing circle | Scale pulse | 4000ms |
| Loading indicators | Opacity pulse | 600ms |

---

## Export Formats

All wireframes are available in:
- **PNG**: High-resolution exports (3x)
- **Flutter code**: Implementation-ready widgets

---

## Implementation Notes

1. Use `SafeArea` widget for notch handling
2. Implement `Hero` animations for navigation
3. Use `AnimatedContainer` for interactive states
4. Cache gradient decorations for performance
5. Lazy load toolkit items
6. Store mood data in local Hive database
