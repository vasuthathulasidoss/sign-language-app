#!/usr/bin/env python3
"""
Data Collection Script for Sign Language Recognition Dataset
This script helps collect training data for gesture recognition models
"""

import cv2
import os
import sys
from pathlib import Path

def create_dataset_folder(base_path="sign_language_dataset"):
    """Create the base dataset folder structure"""
    Path(base_path).mkdir(exist_ok=True)
    return base_path

def collect_gesture_data(gesture_name, num_images=200, base_path="sign_language_dataset"):
    """
    Collect images for a specific gesture
    
    Args:
        gesture_name (str): Name of the gesture (e.g., "hello", "thank_you")
        num_images (int): Number of images to capture
        base_path (str): Base dataset path
    """
    gesture_path = os.path.join(base_path, gesture_name)
    Path(gesture_path).mkdir(parents=True, exist_ok=True)
    
    cap = cv2.VideoCapture(0)
    
    if not cap.isOpened():
        print("Error: Could not open webcam")
        return
    
    print(f"\n{'='*60}")
    print(f"Collecting data for: {gesture_name.upper()}")
    print(f"Target: {num_images} images")
    print(f"{'='*60}")
    print("Press 'SPACE' to capture image")
    print("Press 'Q' to finish collecting for this gesture")
    print(f"{'='*60}\n")
    
    captured_count = 0
    frame_count = 0
    
    while captured_count < num_images:
        ret, frame = cap.read()
        
        if not ret:
            print("Error: Could not read frame")
            break
        
        # Flip the frame for a mirror effect
        frame = cv2.flip(frame, 1)
        
        # Add progress text
        cv2.putText(
            frame,
            f"Gesture: {gesture_name} | Captured: {captured_count}/{num_images}",
            (10, 30),
            cv2.FONT_HERSHEY_SIMPLEX,
            0.7,
            (0, 255, 0),
            2
        )
        
        cv2.imshow(f"Capturing: {gesture_name}", frame)
        
        key = cv2.waitKey(1) & 0xFF
        
        if key == ord(' '):  # Space to capture
            filename = f"{gesture_name}_{captured_count+1:04d}.jpg"
            filepath = os.path.join(gesture_path, filename)
            cv2.imwrite(filepath, frame)
            captured_count += 1
            print(f"✓ Captured {captured_count}/{num_images}: {filename}")
        
        elif key == ord('q'):  # Q to quit
            break
        
        frame_count += 1
    
    cap.release()
    cv2.destroyAllWindows()
    
    print(f"\n✓ Completed: Captured {captured_count} images for '{gesture_name}'")
    print(f"  Saved to: {gesture_path}\n")

def collect_multiple_gestures():
    """Interactive script to collect multiple gestures"""
    base_path = create_dataset_folder()
    print("\n" + "="*60)
    print("  SIGN LANGUAGE GESTURE DATA COLLECTION TOOL")
    print("="*60 + "\n")
    
    while True:
        gesture_name = input("Enter gesture name (or 'done' to exit): ").strip().lower()
        
        if gesture_name == 'done':
            print("\n✓ Dataset collection complete!")
            print(f"Dataset saved to: {os.path.abspath(base_path)}\n")
            break
        
        if not gesture_name:
            print("Please enter a valid gesture name\n")
            continue
        
        try:
            num_images = int(input(f"How many images for '{gesture_name}'? (default 200): ") or "200")
        except ValueError:
            num_images = 200
        
        collect_gesture_data(gesture_name, num_images, base_path)

def list_collected_data(base_path="sign_language_dataset"):
    """List all collected gesture data"""
    if not os.path.exists(base_path):
        print("No dataset found yet")
        return
    
    print(f"\n{'='*60}")
    print("COLLECTED GESTURE DATA")
    print(f"{'='*60}\n")
    
    total_images = 0
    for gesture in sorted(os.listdir(base_path)):
        gesture_path = os.path.join(base_path, gesture)
        if os.path.isdir(gesture_path):
            image_count = len([f for f in os.listdir(gesture_path) if f.endswith(('.jpg', '.png'))])
            total_images += image_count
            status = "✓" if image_count >= 100 else "⚠"
            print(f"{status} {gesture:20s} - {image_count:4d} images")
    
    print(f"\n{'='*60}")
    print(f"Total: {total_images} images")
    print(f"Gestures: {len([d for d in os.listdir(base_path) if os.path.isdir(os.path.join(base_path, d))])}")
    print(f"{'='*60}\n")

if __name__ == "__main__":
    print("\nSign Language Recognition Dataset Collection Tool")
    print("Developed with MediaPipe\n")
    
    if len(sys.argv) > 1:
        command = sys.argv[1].lower()
        
        if command == "list":
            list_collected_data()
        
        elif command == "collect":
            gesture = sys.argv[2] if len(sys.argv) > 2 else None
            num_images = int(sys.argv[3]) if len(sys.argv) > 3 else 200
            
            if gesture:
                collect_gesture_data(gesture, num_images)
            else:
                print("Usage: python collect_data.py collect <gesture_name> [num_images]")
        
        else:
            print("Usage:")
            print("  python collect_data.py              - Interactive collection")
            print("  python collect_data.py list         - Show collected data")
            print("  python collect_data.py collect <name> [count] - Collect specific gesture")
    
    else:
        collect_multiple_gestures()
