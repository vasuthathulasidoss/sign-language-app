# Tamil Sign Language (TSL) Training Models Guide

## Overview
This document provides comprehensive guidance for training gesture recognition models specifically for Tamil Sign Language (TSL).

---

## Part 1: Tamil Sign Language Gestures Dictionary

### Core TSL Gestures (Priority for Training)

#### Communication & Social (20 gestures)
1. **வணக்கம்** (Vanakkam - Hello/Goodbye)
   - Gesture: Both hands raised, palms together, slight bow
   
2. **நன்றி** (Nandri - Thank You)
   - Gesture: Hand to heart, then extended outward
   
3. **மன்னிக்கவும்** (Mannikkavum - Sorry)
   - Gesture: Hand on chest, contrite facial expression
   
4. **ஆம்** (Aamam - Yes)
   - Gesture: Nodding head with hand motion
   
5. **இல்லை** (Illai - No)
   - Gesture: Shaking head with hand waving
   
6. **தயவு செய்து** (Thayavu Seithu - Please)
   - Gesture: Open palm facing up
   
7. **உதவி** (Uthai - Help)
   - Gesture: Hands crossed, then opened upward

#### Family Members (10 gestures)
8. **அம்மா** (Amma - Mother)
   - Gesture: Hand touching cheek/chin
   
9. **அப்பா** (Appa - Father)
   - Gesture: Hand touching forehead
   
10. **சகோதரி** (Sakodhari - Sister)
    - Gesture: Point to self, then make female sign
    
11. **சகோதரன்** (Sakodaran - Brother)
    - Gesture: Point to self, then make male sign

#### Emotions (10 gestures)
12. **சந்தோஷ** (Santhosham - Happy)
    - Gesture: Smile with hands raised
    
13. **சோகம்** (Sogam - Sad)
    - Gesture: Frown with hands down
    
14. **கோபம்** (Gopam - Angry)
    - Gesture: Fisted hands, furrowed brow
    
15. **பயம்** (Bayam - Fear)
    - Gesture: Hands to face, frightened expression

#### Food & Drink (8 gestures)
16. **தண்ணீர்** (Thanneer - Water)
    - Gesture: C-hand to mouth
    
17. **உணவு** (Unavu - Food)
    - Gesture: Fingers to mouth (eating motion)
    
18. **பால்** (Paal - Milk)
    - Gesture: Milking motion
    
19. **சாய்** (Chai - Tea)
    - Gesture: Cup holding motion, sipping

#### Body Parts (12 gestures)
20. **தலை** (Thalai - Head)
    - Gesture: Point to head
    
21. **கண்** (Kan - Eye)
    - Gesture: Point to eye
    
22. **காது** (Kaathu - Ear)
    - Gesture: Point to ear
    
23. **முக்கு** (Mukku - Nose)
    - Gesture: Point to nose
    
24. **வாய்** (Vai - Mouth)
    - Gesture: Point to mouth
    
25. **கை** (Kai - Hand)
    - Gesture: Extend hand
    
26. **பாதம்** (Paatham - Foot)
    - Gesture: Point to foot

#### Numbers 1-10 (10 gestures)
27-36. **ஒன்று to பத்து** (One to Ten)
- Stroke indicators: Individual fingers

#### Colors (8 gestures)
37. **சிவப்பு** (Sivappu - Red)
    - Gesture: Rub lips (red)
    
38. **நீலம்** (Neelam - Blue)
    - Gesture: Wave across sky
    
39. **பச்சை** (Pacchai - Green)
    - Gesture: Rub grass motion
    
40. **மஞ்சள்** (Manjal - Yellow)
    - Gesture: Rub turmeric motion

#### Actions & Verbs (15 gestures)
41. **ஓட்டம்** (Ottam - Run)
    - Gesture: Running arms motion
    
42. **நடந்து** (Naththu - Walk)
    - Gesture: Legs walking motion
    
43. **உட்கார்** (Utkaar - Sit)
    - Gesture: Downward motion
    
44. **நற்குளு** (Narkulu - Stand)
    - Gesture: Upright posture
    
45. **தூக்கம்** (Thukkam - Sleep)
    - Gesture: Head tilted on hand
    
46. **சாப்பிடு** (Saapidu - Eat)
    - Gesture: Fingers to mouth

#### Time (8 gestures)
47. **இன்று** (Inru - Today)
    - Gesture: Point downward (now)
    
48. **நாளை** (Naalai - Tomorrow)
    - Gesture: Thumb backward over shoulder
    
49. **நேற்று** (Nettru - Yesterday)
    - Gesture: Thumb over shoulder forward
    
50. **காலை** (Kalai - Morning)
    - Gesture: Fingers coming up (sunrise)

---

## Part 2: Step-by-Step Model Training

### Phase 1: Data Collection Setup

#### Equipment Needed
```
- Webcam (minimum 720p)
- Good lighting (natural or LED)
- Neutral background (white/light wall)
- Consistent room temperature
- Clear space for hand movements
```

#### Data Collection Checklist
- [ ] Create 50 gesture folders (start with priority gestures)
- [ ] Collect 500-1000 images per gesture
- [ ] Multiple angles (front, left, right)
- [ ] Different distances (close, medium, far)
- [ ] Different hand sizes/positions
- [ ] Various lighting conditions
- [ ] Different backgrounds (optional)

### Phase 2: Data Preparation

#### Folder Structure
```
tamil_sign_dataset/
├── vanakkam/           (200+ images)
├── nandri/            (200+ images)
├── mannikavum/        (200+ images)
├── aammam/            (200+ images)
├── illai/             (200+ images)
├── amman/             (200+ images)
├── appa/              (200+ images)
├── santhosham/        (200+ images)
├── sogam/             (200+ images)
├── gopam/             (200+ images)
└── ... (more gestures)
```

#### Image Preparation
```python
# Recommended image specifications
- Size: 256x256 or 512x512 pixels
- Format: JPG quality 90% or PNG
- Color: RGB or Grayscale
- Orientation: Portrait (vertical)
- Aspect ratio: Square (1:1)
```

### Phase 3: Google Colab Training

#### Step 1: Prepare Dataset
```python
# Upload to Google Drive:
# 1. Create folder: /My Drive/tamil_sign_dataset/
# 2. Upload all gesture subfolders
# 3. Verify folder structure
```

#### Step 2: Run Training Script
```python
# Modified training code for TSL:

from mediapipe_model_maker import gesture_recognizer
import os

# Path to dataset
dataset_path = '/content/drive/MyDrive/tamil_sign_dataset'

# Load dataset
data = gesture_recognizer.Dataset.from_folder(
    dirname=dataset_path,
    hparams=gesture_recognizer.HandDataPreprocessingParams()
)

# Split data: 80% train, 10% validation, 10% test
train_data, rest_data = data.split(0.8)
validation_data, test_data = rest_data.split(0.5)

# Configure training parameters
hparams = gesture_recognizer.HParams(
    export_dir="exported_model",
    epochs=100,           # Increase for TSL-specific training
    batch_size=4,         # Smaller batch for better accuracy
    warmup_epochs=5,
    learning_rate=0.001
)

options = gesture_recognizer.GestureRecognizerOptions(hparams=hparams)

# Train model
model = gesture_recognizer.GestureRecognizer.create(
    train_data=train_data,
    validation_data=validation_data,
    options=options
)

# Evaluate
loss, accuracy = model.evaluate(test_data, batch_size=1)
print(f"Test Loss: {loss}")
print(f"Test Accuracy: {accuracy}")

# Export
model.export_model()
```

#### Step 3: Download Model
```python
# Download the trained model
from google.colab import files
files.download('exported_model/gesture_recognizer.task')
```

### Phase 4: Deploy Model

#### Option 1: Direct Deployment
```bash
# 1. Copy model file
cp gesture_recognizer.task public/

# 2. Rename (optional)
mv public/gesture_recognizer.task public/tamil_sign_recognizer.task

# 3. Update .env
echo "REACT_APP_GESTURE_MODEL_PATH=/tamil_sign_recognizer.task" >> .env

# 4. Restart app
npm start
```

#### Option 2: Progressive Deployment
```bash
# Keep multiple models
# - english_model.task
# - tamil_model.task
# - mixed_model.task

# Update UI to select model
```

---

## Part 3: Advanced Training Techniques

### Data Augmentation
```python
# Enhance dataset with transformations:
- Rotation: ±15 degrees
- Scaling: 0.8x to 1.2x
- Brightness: ±20%
- Contrast: ±10%
- Flip: Horizontal (mirror)
- Noise: Gaussian 5-10%
```

### Fine-tuning Hyperparameters
```python
# For better accuracy:
hparams = gesture_recognizer.HParams(
    export_dir="exported_model",
    epochs=150,              # Extended training
    batch_size=2,           # Very small batch
    learning_rate=0.0001,   # Lower learning rate
    warmup_epochs=10,
    regularization=0.001    # L2 regularization
)
```

### Cross-validation
```python
# Use k-fold cross-validation:
# k = 5 (recommended)
# Helps prevent overfitting
# Better generalization
```

---

## Part 4: Model Evaluation

### Performance Metrics
```
Accuracy:        >= 95%  (target)
Precision:       >= 93%
Recall:          >= 92%
F1-Score:        >= 0.92
Inference Time:  < 50ms per frame
```

### Testing Checklist
- [ ] Portrait orientation works
- [ ] Landscape orientation works
- [ ] Different lighting conditions
- [ ] Different hand sizes
- [ ] Multiple hand signs
- [ ] Real-time performance good
- [ ] False positive rate low

### Confusion Matrix Analysis
- Identify commonly confused gestures
- Collect more diverse data for those pairs
- Retrain with focus areas

---

## Part 5: Production Optimization

### Model Compression
```
Original Model Size: ~5-10 MB
Compressed Size:     ~500 KB - 2 MB
Compression Tech:    Quantization, Pruning
```

### Deployment Optimization
```javascript
// Load model efficiently
const loadTamilModel = async () => {
  const modelPath = '/tamil_sign_recognizer.task';
  
  // Preload in background
  const model = await GestureRecognizer.createFromOptions(
    vision,
    {
      baseOptions: { modelAssetPath: modelPath },
      numHands: 2,
      runningMode: 'VIDEO'
    }
  );
  
  return model;
};
```

---

## Part 6: Continuous Improvement

### Version Control
```
- v1.0: 50 gestures, 85% accuracy
- v1.1: 50 gestures, 92% accuracy (more data)
- v1.2: 75 gestures, 90% accuracy (expanded)
- v2.0: 100+ gestures, custom model
```

### User Feedback Loop
- Collect misclassifications from app
- Identify problem areas
- Retrain with additional data
- Deploy improved models

### Dataset Evolution
```
Initial: 50 gestures × 200 images = 10,000 images
Month 1: 75 gestures × 300 images = 22,500 images
Month 2: 100 gestures × 500 images = 50,000 images
```

---

## Part 7: Expected Outcomes

### Training Results Timeline

| Phase | Time | Accuracy | Gestures | Status |
|-------|------|----------|----------|--------|
| Initial | 2-4h | 80-85% | 20-30 | Beta |
| Phase 1 | 6-8h | 90-92% | 40-50 | Good |
| Phase 2 | 12-16h | 94-96% | 75-100 | Excellent |
| Final | 20-24h | 97-99% | 100+ | Production |

### Performance Improvement
```
- More data = Better accuracy
- More epochs = Better convergence
- Balanced dataset = Better generalization
- Diverse backgrounds = Better robustness
```

---

## Part 8: Troubleshooting

### Low Accuracy Issues
| Problem | Solution |
|---------|----------|
| <85% accuracy | Collect more data (500+ per gesture) |
| Overfitting | Add data augmentation |
| Poor validation | Balance dataset sizes |
| Confusion between gestures | Add specific training pairs |
| Real-world failures | Test with different people |

### Performance Issues
| Problem | Solution |
|---------|----------|
| Slow inference | Reduce image size |
| High latency | Compress model |
| Crashes on mobile | Optimize memory usage |
| Battery drain | Reduce frame rate |

---

## Part 9: Resources

### Public Tamil Sign Language Datasets
- IndianSL: Hand gesture recognition
- YouTube tutorials: TSL documentation
- Community datasets: Kaggle

### Tools & Libraries
- MediaPipe Model Maker
- TensorFlow Lite
- OpenCV (preprocessing)
- Python 3.7+

### References
- MediaPipe Official Docs
- Gesture Recognition Papers
- Sign Language AI Research

---

## Summary

To train Tamil-specific models:
1. **Collect 500-1000 images** per gesture
2. **Prepare dataset** with proper folder structure
3. **Train on Google Colab** (2-4 hours)
4. **Evaluate accuracy** (target >95%)
5. **Deploy model** to React app
6. **Monitor performance** in production
7. **Iterate and improve** with user feedback

**Estimated Timeline:** 1-2 weeks for 50-100 gestures
**Target Accuracy:** 95-99%
**Result:** Production-ready Tamil Sign Language AI model
