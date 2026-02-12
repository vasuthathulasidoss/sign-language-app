# Sign Language Recognition Model Training Guide

## Overview
This guide explains how to train improved gesture recognition models for better accuracy.

## Model Training Process

### Step 1: Prepare Your Dataset

1. **Create a folder structure in Google Drive:**
   ```
   sign_language_dataset/
   ├── hello/
   │   ├── IMG_001.jpg
   │   ├── IMG_002.jpg
   │   └── ... (more images)
   ├── thank_you/
   │   ├── IMG_001.jpg
   │   └── ... (more images)
   ├── yes/
   ├── no/
   └── ... (more gesture classes)
   ```

2. **Image Requirements:**
   - **Minimum 100-200 images per gesture** (more is better for accuracy)
   - **Size:** 256x256 pixels or larger
   - **Format:** JPG or PNG
   - **Quality:** Clear, well-lit images showing hand positions clearly
   - **Variations:** Include different lighting, backgrounds, angles

### Step 2: Collect Training Data

**Best Practices:**
- Capture images from different camera angles
- Include different lighting conditions
- Show hand from multiple positions
- Include different hand sizes and orientations
- Record at least 500-1000 frames per gesture for better models

**Tools for data collection:**
- Use your webcam with a Python script
- Use mobile phone to capture images
- Use existing sign language datasets from:
  - ASL Fingerspelling Dataset
  - WLASL (World Level American Sign Language)
  - Dr. David Kelly's dataset

### Step 3: Train on Google Colab

1. **Open the training notebook:**
   - `Code For Training the Model/SLR_MODEL_TRAINING.ipynb`

2. **Upload dataset to Google Drive:**
   - Go to `My Drive` in Google Drive
   - Create a folder named `sign_language_dataset`
   - Upload all gesture folders

3. **Run in Google Colab:**
   - Open `SLR_MODEL_TRAINING.ipynb` in Colab
   - Login to Google Drive (cell 2)
   - Update `my_folder_path` to match your dataset location
   - Run all cells in order

4. **Training Parameters to Adjust:**
   ```python
   # In the training cell, modify:
   hparams = gesture_recognizer.HParams(
       export_dir="exported_model",
       epochs=50,  # Increase for better accuracy (default: 30)
       batch_size=8,  # Smaller batch size for more data
       warmup_epochs=5
   )
   ```

5. **Monitor Training:**
   - Watch the validation accuracy increase
   - Target: >95% validation accuracy
   - Training takes 2-4 hours on Colab (free or Pro)

### Step 4: Download and Use New Model

1. **Download the trained model:**
   - The notebook downloads `gesture_recognizer.task`
   - Save to: `Trained Model/` folder

2. **Update your app:**
   ```bash
   # Replace the old model
   Copy gesture_recognizer.task -> public/sign_language_recognizer_25-04-2023.task
   ```

3. **Restart dev server:**
   ```bash
   npm start
   ```

## Tips for Better Accuracy

### Data Quality
- ✅ More data = Better accuracy
- ✅ Consistent lighting in training data
- ✅ Clear hand visibility
- ✅ High resolution images
- ✅ Diverse angles and positions

### Training Optimization
- ✅ Use at least 500 images per gesture
- ✅ Balance dataset (same number of images per class)
- ✅ Increase epochs (30-100) for more training
- ✅ Reduce batch size for limited data (4-8)
- ✅ Use data augmentation

### Model Evaluation
- ✅ Test on different lighting conditions
- ✅ Test on different skin tones
- ✅ Test on different hand sizes
- ✅ Keep 20% of data separate for testing

## Expected Results

- **With 100 images/gesture:** ~85-90% accuracy
- **With 500 images/gesture:** ~92-96% accuracy
- **With 1000+ images/gesture:** ~96-99% accuracy

## Dataset Resources

### Public Datasets
1. **WLASL (World Level ASL):**
   - https://github.com/dxli94/WLASL
   - 2,000+ gesture classes
   - High quality videos

2. **ASL Fingerspelling:**
   - Kaggle: "ASL Fingerspelling"
   - 30,000+ images
   - 26 letters + numbers

3. **Dr. David Kelly's Dataset:**
   - https://www.kaggle.com/
   - Various sign languages
   - Free and open

## Common Issues

### Low Accuracy
- Solution: Collect more diverse data
- Solution: Increase image resolution
- Solution: Increase training epochs
- Solution: Balance dataset samples

### Overfitting
- Solution: Add data augmentation
- Solution: Reduce model complexity
- Solution: Use early stopping
- Solution: Increase dropout

### Model won't load
- Check file path is correct
- Ensure model file in `/public` folder
- Check file name spelling
- Verify `.task` file is valid

## Next Steps

1. Collect 500+ images per gesture
2. Train on Colab for 2-4 hours
3. Evaluate accuracy (target >95%)
4. Deploy new model to your app
5. Test in real-world conditions
6. Iterate and improve

## Questions?
- Check MediaPipe documentation: https://mediapipe.dev
- MediaPipe Model Maker: https://developers.google.com/mediapipe/solutions/model_maker
- Official GitHub: https://github.com/google/mediapipe
