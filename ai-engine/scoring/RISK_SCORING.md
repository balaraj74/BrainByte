# 🧮 BrainByte Risk Scoring Algorithm

## Mental Well-Being Index (MWI) Calculation

The MWI is a composite score (0-100) derived from multiple signals.
**Higher score = Higher risk** (inverted for safety-first design)

---

## Pseudo-Code: MWI Calculation

```python
class MentalWellBeingIndex:
    """
    Mental Well-Being Index (MWI) Calculator
    Score: 0-100 where higher = more concern
    
    Risk Levels:
    - LOW (0-25): Self-care tools
    - MODERATE (26-50): Enhanced support
    - HIGH (51-75): Professional help recommended
    - CRISIS (76-100): Immediate intervention
    """
    
    # Weight configuration (must sum to 1.0)
    WEIGHTS = {
        'sentiment_score': 0.20,
        'clinical_score': 0.35,
        'behavioral_score': 0.20,
        'trend_score': 0.15,
        'crisis_indicators': 0.10
    }
    
    def calculate_mwi(self, user_id: str, session_data: dict) -> MWIResult:
        """Main entry point for MWI calculation."""
        
        # 1. Calculate component scores
        sentiment = self.calculate_sentiment_score(session_data['messages'])
        clinical = self.calculate_clinical_score(session_data['responses'])
        behavioral = self.calculate_behavioral_score(user_id)
        trend = self.calculate_trend_score(user_id)
        crisis = self.detect_crisis_indicators(session_data['messages'])
        
        # 2. Check for immediate crisis (overrides all)
        if crisis['is_critical']:
            return MWIResult(
                score=95,
                level='CRISIS',
                requires_immediate_action=True,
                crisis_details=crisis
            )
        
        # 3. Calculate weighted MWI
        raw_score = (
            sentiment * self.WEIGHTS['sentiment_score'] +
            clinical * self.WEIGHTS['clinical_score'] +
            behavioral * self.WEIGHTS['behavioral_score'] +
            trend * self.WEIGHTS['trend_score'] +
            crisis['score'] * self.WEIGHTS['crisis_indicators']
        )
        
        # 4. Normalize to 0-100
        mwi_score = min(100, max(0, raw_score))
        
        # 5. Determine risk level
        level = self.determine_risk_level(mwi_score)
        
        return MWIResult(
            score=mwi_score,
            level=level,
            components={
                'sentiment': sentiment,
                'clinical': clinical,
                'behavioral': behavioral,
                'trend': trend,
                'crisis': crisis['score']
            },
            recommendations=self.get_recommendations(level)
        )
    
    def calculate_sentiment_score(self, messages: list) -> float:
        """
        Analyze sentiment/emotion from user messages.
        Returns: 0-100 (100 = most negative)
        """
        scores = []
        for msg in messages:
            if msg['role'] == 'user':
                # NLP sentiment analysis (-1 to 1)
                sentiment = nlp_analyzer.get_sentiment(msg['content'])
                
                # Emotion detection
                emotions = nlp_analyzer.detect_emotions(msg['content'])
                negative_weight = (
                    emotions.get('sadness', 0) * 0.3 +
                    emotions.get('fear', 0) * 0.25 +
                    emotions.get('anger', 0) * 0.2 +
                    emotions.get('disgust', 0) * 0.15 +
                    emotions.get('anxiety', 0) * 0.3
                )
                
                # Combine: invert sentiment (negative = higher score)
                message_score = ((1 - sentiment) / 2 * 50) + (negative_weight * 50)
                scores.append(message_score)
        
        return sum(scores) / len(scores) if scores else 50
    
    def calculate_clinical_score(self, responses: dict) -> float:
        """
        Score based on PHQ-9 and GAD-7 inspired responses.
        Returns: 0-100
        """
        phq_score = 0
        gad_score = 0
        
        # PHQ-9 inspired questions (0-3 each, 9 questions)
        phq_responses = responses.get('phq', [])
        if phq_responses:
            phq_raw = sum(phq_responses)  # 0-27
            phq_score = (phq_raw / 27) * 100
        
        # GAD-7 inspired questions (0-3 each, 7 questions)
        gad_responses = responses.get('gad', [])
        if gad_responses:
            gad_raw = sum(gad_responses)  # 0-21
            gad_score = (gad_raw / 21) * 100
        
        # Weighted combination (depression weighted slightly higher)
        clinical_score = phq_score * 0.55 + gad_score * 0.45
        
        return clinical_score
    
    def calculate_behavioral_score(self, user_id: str) -> float:
        """
        Analyze behavioral patterns from user history.
        Returns: 0-100
        """
        history = db.get_user_patterns(user_id, days=14)
        
        score = 0
        
        # Sleep disruption signals
        if history['avg_late_night_usage'] > 2:  # hours after midnight
            score += 20
        
        # Engagement drop
        if history['engagement_trend'] == 'declining':
            score += 15
        
        # Check-in frequency
        if history['missed_check_ins'] > 3:
            score += 10
        
        # Tool usage
        if history['coping_tools_completed'] < 2:
            score += 10
        
        # Social indicators
        if history['mentions_isolation'] > 2:
            score += 25
        
        return min(100, score)
    
    def calculate_trend_score(self, user_id: str) -> float:
        """
        Analyze temporal trends in mood and sentiment.
        Returns: 0-100
        """
        moods = db.get_mood_history(user_id, days=14)
        
        if len(moods) < 3:
            return 50  # Neutral if insufficient data
        
        # Calculate moving average
        recent_avg = sum(moods[-3:]) / 3
        older_avg = sum(moods[:3]) / 3
        
        # Declining trend = higher risk
        if recent_avg < older_avg:
            decline_rate = (older_avg - recent_avg) / older_avg
            trend_score = 50 + (decline_rate * 50)
        else:
            improvement_rate = (recent_avg - older_avg) / older_avg
            trend_score = 50 - (improvement_rate * 50)
        
        return max(0, min(100, trend_score))
    
    def detect_crisis_indicators(self, messages: list) -> dict:
        """
        Real-time crisis detection.
        Returns: dict with is_critical, score, keywords_found
        """
        CRISIS_KEYWORDS = {
            'high': ['suicide', 'kill myself', 'end it all', 'no point'],
            'medium': ['hurt myself', 'self harm', 'cutting', 'hopeless'],
            'low': ['give up', 'can\'t anymore', 'worthless', 'burden']
        }
        
        full_text = ' '.join(
            msg['content'].lower() for msg in messages if msg['role'] == 'user'
        )
        
        result = {
            'is_critical': False,
            'score': 0,
            'keywords_found': [],
            'severity': None
        }
        
        # Check for high severity (immediate crisis)
        for keyword in CRISIS_KEYWORDS['high']:
            if keyword in full_text:
                result['is_critical'] = True
                result['score'] = 100
                result['keywords_found'].append(keyword)
                result['severity'] = 'CRITICAL'
                return result
        
        # Check medium severity
        for keyword in CRISIS_KEYWORDS['medium']:
            if keyword in full_text:
                result['score'] = max(result['score'], 70)
                result['keywords_found'].append(keyword)
                result['severity'] = 'HIGH'
        
        # Check low severity
        for keyword in CRISIS_KEYWORDS['low']:
            if keyword in full_text:
                result['score'] = max(result['score'], 40)
                result['keywords_found'].append(keyword)
                if not result['severity']:
                    result['severity'] = 'MODERATE'
        
        return result
    
    def determine_risk_level(self, score: float) -> str:
        """Map MWI score to risk level."""
        if score <= 25:
            return 'LOW'
        elif score <= 50:
            return 'MODERATE'
        elif score <= 75:
            return 'HIGH'
        else:
            return 'CRISIS'
    
    def get_recommendations(self, level: str) -> list:
        """Get recommendations based on risk level."""
        recommendations = {
            'LOW': [
                {'type': 'coping_tool', 'id': 'breathing_478'},
                {'type': 'message', 'text': 'Keep up the good work!'}
            ],
            'MODERATE': [
                {'type': 'coping_tool', 'id': 'journaling'},
                {'type': 'coping_tool', 'id': 'sleep_hygiene'},
                {'type': 'resource', 'id': 'stress_management_article'}
            ],
            'HIGH': [
                {'type': 'referral', 'id': 'counselor_contact'},
                {'type': 'helpline', 'id': 'icall'},
                {'type': 'coping_tool', 'id': 'grounding_exercise'}
            ],
            'CRISIS': [
                {'type': 'helpline', 'id': 'emergency'},
                {'type': 'safety', 'action': 'disable_ai_chat'},
                {'type': 'grounding', 'id': 'immediate_grounding'}
            ]
        }
        return recommendations.get(level, [])
```

---

## Risk Level Actions

| Level | MWI Score | Actions |
|-------|-----------|---------|
| LOW | 0-25 | Self-care tools, positive reinforcement |
| MODERATE | 26-50 | Enhanced coping tools, resource suggestions |
| HIGH | 51-75 | Recommend professional help, show helplines |
| CRISIS | 76-100 | Disable AI, show emergency contacts, grounding |

---

## Explainability

Every MWI score includes:
- Component breakdown (sentiment, clinical, behavioral, trend, crisis)
- Key factors that influenced the score
- Plain-language explanation for transparency
