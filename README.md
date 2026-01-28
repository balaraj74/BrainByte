# 🧠 BrainByte

## AI-Powered Mental Health Screening & Support Platform for Students

[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![WHO Guidelines](https://img.shields.io/badge/WHO-Compliant-green.svg)](https://www.who.int/mental_health)
[![UNICEF Framework](https://img.shields.io/badge/UNICEF-Aligned-blue.svg)](https://www.unicef.org)
[![Privacy](https://img.shields.io/badge/Privacy-First-purple.svg)](docs/PRIVACY.md)

---

## 🎯 Mission

BrainByte is a **confidential, ethical, and clinically-guided** AI platform designed to detect early warning signs of mental health challenges in school and college students (ages 13-25). 

**BrainByte does NOT diagnose mental illness.** It identifies early indicators of stress, anxiety, burnout, and depression, providing safe pathways to support and professional help.

---

## ✨ Key Features

### 🔒 Privacy-First Design
- Anonymous UUID-based identity
- End-to-end encryption
- Auto-delete sensitive conversations
- Zero data selling policy

### 🤖 AI-Powered Screening
- Guided conversational check-ins
- PHQ-9 & GAD-7 inspired assessments
- Sentiment & emotion analysis
- Mental Well-Being Index (MWI)

### 📊 Mood & Wellness Tracking
- Daily mood logging
- Emotional trend visualization
- Burnout detection patterns
- Academic stress monitoring

### 🛡️ Crisis Safety System
- Real-time crisis detection
- Emergency helpline integration
- Immediate grounding exercises
- Trusted adult contact facilitation

### 🧰 Personalized Coping Toolkit
- AI-recommended coping strategies
- Breathing exercises
- Journaling prompts
- Sleep & focus tips

### 🌐 Accessibility
- Multi-language support (English + Indian languages)
- Low-bandwidth optimized
- Offline-first architecture
- Screen reader compatible

---

## 🏗️ Architecture Overview

```
┌─────────────────────────────────────────────────────────────────┐
│                         CLIENT LAYER                            │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────────────────┐  │
│  │ Mobile App  │  │  Web App    │  │  Progressive Web App    │  │
│  │  (Flutter)  │  │  (React)    │  │       (PWA)             │  │
│  └─────────────┘  └─────────────┘  └─────────────────────────┘  │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                        API GATEWAY                              │
│  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌────────────────────┐  │
│  │  Auth    │ │  Rate    │ │  Load    │ │  Request           │  │
│  │  Layer   │ │  Limiter │ │  Balancer│ │  Validation        │  │
│  └──────────┘ └──────────┘ └──────────┘ └────────────────────┘  │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                      BACKEND SERVICES                           │
│  ┌────────────┐ ┌────────────┐ ┌────────────┐ ┌──────────────┐  │
│  │   User     │ │  Session   │ │  Check-in  │ │   Referral   │  │
│  │  Service   │ │  Service   │ │  Service   │ │   Service    │  │
│  └────────────┘ └────────────┘ └────────────┘ └──────────────┘  │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                      AI ENGINE (CORE)                           │
│  ┌────────────────────────────────────────────────────────────┐ │
│  │              Conversational AI Layer                       │ │
│  │   Guided chatbot • Empathetic responses • Bounded scope    │ │
│  └────────────────────────────────────────────────────────────┘ │
│  ┌────────────────────────────────────────────────────────────┐ │
│  │            NLP & Sentiment Analysis Layer                  │ │
│  │   Emotion classification • Stress detection • Trends      │ │
│  └────────────────────────────────────────────────────────────┘ │
│  ┌────────────────────────────────────────────────────────────┐ │
│  │              Clinical Rule Engine                          │ │
│  │   PHQ-9 logic • GAD-7 logic • Burnout index • Explainable │ │
│  └────────────────────────────────────────────────────────────┘ │
│  ┌────────────────────────────────────────────────────────────┐ │
│  │              Risk Scoring Engine                           │ │
│  │   Mental Well-Being Index (MWI) • Crisis detection         │ │
│  └────────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                        DATA LAYER                               │
│  ┌────────────┐ ┌────────────┐ ┌────────────┐ ┌──────────────┐  │
│  │ PostgreSQL │ │   Redis    │ │  Encrypted │ │   Audit      │  │
│  │  (Primary) │ │  (Cache)   │ │  Blob Store│ │   Logs       │  │
│  └────────────┘ └────────────┘ └────────────┘ └──────────────┘  │
└─────────────────────────────────────────────────────────────────┘
```

---

## 📁 Project Structure

```
BrainByte/
├── docs/                          # Documentation
│   ├── ARCHITECTURE.md            # System architecture
│   ├── API_CONTRACTS.md           # API specifications
│   ├── DATABASE_SCHEMA.md         # Database design
│   ├── ETHICAL_GUIDELINES.md      # Ethics & safety
│   ├── DEPLOYMENT.md              # Deployment guide
│   └── PITCH.md                   # Hackathon pitch
│
├── design/                        # UI/UX Design
│   ├── wireframes/                # UI wireframes
│   ├── conversation-flows/        # Chatbot flows
│   └── design-system/             # Design tokens
│
├── mobile/                        # Flutter Mobile App
│   ├── lib/
│   │   ├── core/                  # Core utilities
│   │   ├── features/              # Feature modules
│   │   ├── shared/                # Shared components
│   │   └── main.dart
│   └── pubspec.yaml
│
├── backend/                       # Python FastAPI Backend
│   ├── app/
│   │   ├── api/                   # API routes
│   │   ├── core/                  # Core config
│   │   ├── models/                # Data models
│   │   ├── services/              # Business logic
│   │   └── ai/                    # AI engine
│   └── requirements.txt
│
├── ai-engine/                     # AI/ML Components
│   ├── nlp/                       # NLP pipeline
│   ├── scoring/                   # Risk scoring
│   ├── clinical/                  # Clinical rules
│   └── models/                    # Trained models
│
└── infrastructure/                # DevOps & Deployment
    ├── docker/
    ├── kubernetes/
    └── terraform/
```

---

## 🚀 Quick Start

### Prerequisites
- Flutter SDK 3.16+
- Python 3.11+
- Docker & Docker Compose
- Node.js 18+ (for tooling)

### Development Setup

```bash
# Clone the repository
git clone https://github.com/your-org/brainbyte.git
cd brainbyte

# Start backend services
cd backend
pip install -r requirements.txt
uvicorn app.main:app --reload

# Start mobile app
cd ../mobile
flutter pub get
flutter run
```

---

## 📜 Compliance & Standards

- **WHO Mental Health Guidelines**: Adherent to WHO's digital mental health standards
- **UNICEF Adolescent Framework**: Aligned with child & adolescent well-being principles
- **HIPAA-Inspired**: Privacy controls inspired by healthcare data protection
- **GDPR-Ready**: User data rights and consent management
- **508/WCAG 2.1**: Accessibility compliance

---

## 🤝 Contributing

We welcome contributions! Please read our [Contributing Guidelines](CONTRIBUTING.md) before submitting PRs.

---

## 📄 License

This project is licensed under the MIT License - see [LICENSE](LICENSE) for details.

---

## 📞 Support

- Documentation: [docs.brainbyte.ai](https://docs.brainbyte.ai)
- Issues: [GitHub Issues](https://github.com/your-org/brainbyte/issues)
- Email: support@brainbyte.ai

---

<p align="center">
  <strong>🧠 BrainByte — A calm friend. A safe space. A bridge to help.</strong>
</p>
