# 🔤 BrainByte NLP Pipeline

## Overview

Multi-stage NLP pipeline for sentiment analysis, emotion detection, and linguistic marker identification.

---

## Pipeline Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                      INPUT TEXT                                  │
│              (User message in any supported language)           │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                 STAGE 1: PREPROCESSING                          │
│  • Language detection                                           │
│  • Text normalization                                           │
│  • Tokenization                                                 │
│  • Emoji-to-text conversion                                     │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│               STAGE 2: LANGUAGE EMBEDDING                       │
│  • XLM-RoBERTa for multilingual support                        │
│  • Sentence-level embeddings                                    │
│  • Context-aware representations                                │
└─────────────────────────────────────────────────────────────────┘
                              │
          ┌───────────────────┼───────────────────┐
          ▼                   ▼                   ▼
┌──────────────────┐ ┌──────────────────┐ ┌──────────────────┐
│ STAGE 3A:        │ │ STAGE 3B:        │ │ STAGE 3C:        │
│ SENTIMENT        │ │ EMOTION          │ │ LINGUISTIC       │
│ ANALYSIS         │ │ CLASSIFICATION   │ │ MARKERS          │
│                  │ │                  │ │                  │
│ • Polarity score │ │ • Joy            │ │ • Hopelessness   │
│ • Confidence     │ │ • Sadness        │ │ • Cognitive      │
│ • Subjectivity   │ │ • Fear           │ │   distortions    │
│                  │ │ • Anger          │ │ • Self-blame     │
│                  │ │ • Surprise       │ │ • Catastrophizing│
│                  │ │ • Anxiety        │ │                  │
└──────────────────┘ └──────────────────┘ └──────────────────┘
          │                   │                   │
          └───────────────────┼───────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                STAGE 4: AGGREGATION & SCORING                   │
│  • Combine all signals                                          │
│  • Apply weights                                                │
│  • Generate NLP score (0-100)                                   │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                        OUTPUT                                    │
│  {                                                              │
│    sentiment: { polarity: -0.3, confidence: 0.85 },             │
│    emotions: { sadness: 0.7, anxiety: 0.5, ... },              │
│    markers: { hopelessness: true, rumination: false },          │
│    nlp_score: 62                                                │
│  }                                                              │
└─────────────────────────────────────────────────────────────────┘
```

---

## Component Details

### Stage 1: Preprocessing

```python
class TextPreprocessor:
    def process(self, text: str) -> ProcessedText:
        # 1. Detect language
        lang = langdetect.detect(text)  # 'en', 'hi', 'ta', etc.
        
        # 2. Normalize text
        text = unicodedata.normalize('NFKC', text)
        text = text.lower().strip()
        
        # 3. Convert emojis to text
        text = emoji.demojize(text)  # 😢 -> ':crying_face:'
        
        # 4. Tokenize
        tokens = tokenizer.tokenize(text)
        
        return ProcessedText(
            original=text,
            normalized=text,
            language=lang,
            tokens=tokens
        )
```

### Stage 2: Multilingual Embeddings

```python
from transformers import XLMRobertaModel, XLMRobertaTokenizer

class MultilingualEmbedder:
    def __init__(self):
        self.model = XLMRobertaModel.from_pretrained('xlm-roberta-base')
        self.tokenizer = XLMRobertaTokenizer.from_pretrained('xlm-roberta-base')
    
    def embed(self, text: str) -> np.ndarray:
        inputs = self.tokenizer(text, return_tensors='pt', truncation=True)
        outputs = self.model(**inputs)
        # Mean pooling for sentence embedding
        return outputs.last_hidden_state.mean(dim=1).detach().numpy()
```

### Stage 3A: Sentiment Analysis

```python
class SentimentAnalyzer:
    def analyze(self, embedding: np.ndarray, text: str) -> SentimentResult:
        # Fine-tuned classifier on mental health text
        logits = self.sentiment_head(embedding)
        
        polarity = torch.tanh(logits[0]).item()  # -1 to 1
        confidence = torch.sigmoid(logits[1]).item()  # 0 to 1
        
        return SentimentResult(
            polarity=polarity,      # -1 (negative) to 1 (positive)
            confidence=confidence,
            label=self._get_label(polarity)
        )
    
    def _get_label(self, polarity: float) -> str:
        if polarity > 0.3:
            return 'positive'
        elif polarity < -0.3:
            return 'negative'
        return 'neutral'
```

### Stage 3B: Emotion Classification

```python
class EmotionClassifier:
    EMOTIONS = ['joy', 'sadness', 'fear', 'anger', 'surprise', 'anxiety', 'neutral']
    
    def classify(self, embedding: np.ndarray) -> dict:
        logits = self.emotion_head(embedding)
        probs = torch.softmax(logits, dim=-1)
        
        return {
            emotion: probs[i].item()
            for i, emotion in enumerate(self.EMOTIONS)
        }
```

### Stage 3C: Linguistic Marker Detection

```python
class LinguisticMarkerDetector:
    MARKERS = {
        'hopelessness': [
            'no point', 'never get better', 'always be like this',
            'no hope', 'can\'t see future'
        ],
        'cognitive_distortions': {
            'all_or_nothing': ['always', 'never', 'everyone', 'nobody'],
            'catastrophizing': ['worst', 'disaster', 'horrible', 'terrible'],
            'personalization': ['my fault', 'because of me', 'i caused']
        },
        'rumination': [
            'keep thinking', 'can\'t stop', 'over and over',
            'stuck in my head'
        ],
        'isolation': [
            'no one understands', 'alone', 'no friends',
            'nobody cares'
        ]
    }
    
    def detect(self, text: str) -> dict:
        markers = {}
        
        for marker, patterns in self.MARKERS.items():
            if isinstance(patterns, dict):
                # Nested markers (e.g., cognitive_distortions)
                markers[marker] = {}
                for sub_marker, sub_patterns in patterns.items():
                    markers[marker][sub_marker] = self._check_patterns(text, sub_patterns)
            else:
                markers[marker] = self._check_patterns(text, patterns)
        
        return markers
    
    def _check_patterns(self, text: str, patterns: list) -> bool:
        text_lower = text.lower()
        return any(pattern in text_lower for pattern in patterns)
```

---

## Supported Languages

| Language | Code | Support Level |
|----------|------|---------------|
| English | en | Full |
| Hindi | hi | Full |
| Tamil | ta | Partial |
| Telugu | te | Partial |
| Bengali | bn | Partial |
| Marathi | mr | Partial |

*Partial = Sentiment & emotion supported; markers in development*

---

## Model Specifications

| Component | Model | Size | Latency |
|-----------|-------|------|---------|
| Embeddings | XLM-RoBERTa-base | 278M params | ~50ms |
| Sentiment | Fine-tuned head | 1M params | ~5ms |
| Emotion | Multi-label classifier | 2M params | ~5ms |
| Markers | Rule-based + ML | N/A | ~10ms |

**Total pipeline latency**: ~100ms per message

---

## Optimization Techniques

1. **Quantization**: INT8 for 2x speedup
2. **Batching**: Process up to 8 messages together
3. **Caching**: Embedding cache for repeated phrases
4. **ONNX Runtime**: Optimized inference
5. **Edge Models**: Lightweight versions for on-device
