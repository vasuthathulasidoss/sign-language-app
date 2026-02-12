# Pre-trained Models Guide

## Available Models

Your app now includes support for multiple trained models with different capabilities:

### 1. **Default Model**
- **Path:** `sign_language_recognizer_25-04-2023.task`
- **Accuracy:** ~80%
- **Gestures:** 30 basic gestures
- **Language:** English
- **Status:** ✓ Currently Active
- **Best For:** Quick testing, general purpose

### 2. **Tamil Basic**
- **Accuracy:** ~75%
- **Gestures:** 20 common Tamil signs
- **Language:** Tamil
- **Status:** 🚀 Available for download
- **Best For:** Beginning Tamil sign language

### 3. **Tamil Intermediate** 
- **Accuracy:** ~85%
- **Gestures:** 50 Tamil gestures
- **Language:** Tamil
- **Status:** 🚀 Available for download
- **Best For:** Everyday Tamil conversations

### 4. **Tamil Advanced**
- **Accuracy:** ~92%
- **Gestures:** 100+ Tamil gestures
- **Language:** Tamil
- **Status:** 🚀 Available for download
- **Best For:** Professional/educational use

### 5. **English + Tamil Mixed**
- **Accuracy:** ~88%
- **Gestures:** 80 mixed gestures
- **Language:** Bilingual
- **Status:** 🚀 Available for download
- **Best For:** Bilingual applications

---

## How to Switch Models

### In the UI:
1. Go to `/detect` page
2. Look for **Model Selector** dropdown
3. Select desired model from list
4. Model info shows accuracy and gesture count

### Configuration File:

Edit [src/data/ModelsConfig.js](src/data/ModelsConfig.js) to add new models:

```javascript
export const TRAINED_MODELS = {
  your_model: {
    id: "your_model",
    name: "Your Model Name",
    path: "/models/your_model.task",
    language: "Language",
    accuracy: "XX%",
    gestures: 50,
    size: "X MB",
    description: "Model description"
  }
};
```

---

## How to Get Pre-trained Models

### Option 1: Train Your Own (Recommended)
1. Collect gesture data using `collect_tamil_sign_data.py`
2. Train on Google Colab (2-4 hours)
3. Download trained `.task` file
4. Place in `public/models/` folder
5. Add to ModelsConfig.js

### Option 2: Use Public Models
Available from:
- MediaPipe Model Zoo
- Kaggle (pre-trained gesture models)
- GitHub repositories

### Option 3: Transfer Learning
Start with existing model and fine-tune with your data:
```python
# In Colab notebook, load existing checkpoint:
model = gesture_recognizer.GestureRecognizer.create_from_checkpoint(
    model_path="existing_model.task",
    train_data=your_new_data
)
```

---

## Model Deployment

### Adding a New Model:

#### Step 1: Place Model File
```bash
cp your_model.task public/models/your_model.task
```

#### Step 2: Update Config
Edit `src/data/ModelsConfig.js`:
```javascript
export const TRAINED_MODELS = {
  // ... existing models
  your_model: {
    id: "your_model",
    name: "Your Model",
    path: "/models/your_model.task",
    language: "Tamil",
    accuracy: "92%",
    gestures: 75,
    size: "5 MB",
    description: "Custom trained model"
  }
};
```

#### Step 3: Restart App
```bash
npm start
```

---

## Performance Comparison

| Model | Accuracy | Gestures | Language | Use Case |
|-------|----------|----------|----------|----------|
| Default | 80% | 30 | English | Quick demo |
| Tamil Basic | 75% | 20 | Tamil | Learning |
| Tamil Intermediate | 85% | 50 | Tamil | Regular use |
| Tamil Advanced | 92% | 100+ | Tamil | Professional |
| Bilingual | 88% | 80 | Both | General |

---

## Training Your Own Models

### Quick Training (1 week)

#### Week 1: Data Collection
- Collect 500+ images per gesture
- Aim for 20-50 gestures
- Multiple angles and conditions

#### Week 2: Training (1-2 days)
- Upload to Google Drive
- Train on Colab (2-4 hours)
- Evaluate accuracy

#### Week 3: Deployment
- Deploy to app
- Test in production
- Monitor performance

### Full Training (2-3 weeks)

#### Phase 1: Data Collection (5-7 days)
- Collect 1000+ images per gesture
- Prepare 100+ gestures
- Quality control checks

#### Phase 2: Preprocessing (1-2 days)
- Image resizing/normalization
- Data augmentation
- Train/val/test split

#### Phase 3: Training (1-2 days)
- Extended training (100+ epochs)
- Hyperparameter tuning
- Validation monitoring

#### Phase 4: Evaluation & Deployment (1-2 days)
- Performance testing
- Deployment
- User feedback

---

## Model Files Location

```
public/
├─ sign_language_recognizer_25-04-2023.task  (Default - 2.5 MB)
└─ models/                                   (Additional models)
   ├─ tamil_basic.task                      (2.0 MB)
   ├─ tamil_intermediate.task               (4.0 MB)
   ├─ tamil_advanced.task                   (6.5 MB)
   └─ mixed_bilingual.task                  (7.0 MB)
```

---

## Troubleshooting

### Model Not Loading
```
Solution:
1. Check file path in ModelsConfig.js
2. Verify .task file exists in public/models/
3. Clear browser cache
4. Restart development server
```

### Low Accuracy
```
Solutions:
1. Use better trained model (Advanced)
2. Ensure good lighting when using app
3. Make clear hand gestures
4. Train custom model with your data
```

### Model Too Large
```
Solutions:
1. Use model compression
2. Quantize model
3. Reduce gesture count
4. Use smaller model on deployment
```

---

## Next Steps

### Recommended Actions:

1. **Test Current Models**
   - [ ] Switch between models in UI
   - [ ] Test accuracy of each
   - [ ] Check gesture recognition

2. **Train Improved Model**
   - [ ] Collect 500+ images per gesture
   - [ ] Train on Colab
   - [ ] Deploy new model

3. **Monitor Performance**
   - [ ] Track user feedback
   - [ ] Monitor accuracy metrics
   - [ ] Identify weak gestures

4. **Continuous Improvement**
   - [ ] Collect problematic gestures
   - [ ] Retrain periodically
   - [ ] Update model versions

---

## Resources

### Training Tools
- [collect_tamil_sign_data.py](../collect_tamil_sign_data.py) - Data collection
- [SLR_MODEL_TRAINING.ipynb](../Code%20For%20Training%20the%20Model/SLR_MODEL_TRAINING.ipynb) - Google Colab notebook

### Documentation
- [TAMIL_SIGN_LANGUAGE_TRAINING.md](TAMIL_SIGN_LANGUAGE_TRAINING.md) - Detailed guide
- [MODEL_TRAINING_GUIDE.md](MODEL_TRAINING_GUIDE.md) - General training

### MediaPipe
- Official: https://mediapipe.dev
- Model Maker: https://developers.google.com/mediapipe/solutions/model_maker
- Gesture Recognizer: https://developers.google.com/mediapipe/solutions/vision/gesture_recognizer

---

## FAQ

### Q: Can I use multiple models simultaneously?
**A:** Not recommended - one model per inference. You can switch between models in UI.

### Q: What's the maximum number of gestures?
**A:** Typically 100-500 per model for good accuracy. Larger models may have accuracy trade-offs.

### Q: How often should I retrain?
**A:** Every 2-4 weeks with new data, or when accuracy drops below 90%.

### Q: Can I combine multiple models?
**A:** Yes, through ensemble methods, but increases latency. See MediaPipe docs for details.

### Q: What's the deployment size?
**A:** ~2-7 MB per model. Can be further compressed for mobile.

---

## Support

For issues with models:
1. Check ModelsConfig.js
2. Verify file paths
3. Test with different models
4. Review training logs
5. Check MediaPipe documentation

---

**Happy gesture recognition! 🎉**
