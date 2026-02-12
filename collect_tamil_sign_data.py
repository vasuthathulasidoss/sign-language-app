#!/usr/bin/env python3
"""
Tamil Sign Language (TSL) Training Data Collection Tool
Specialized script for collecting gesture data for Tamil sign language recognition
"""

import cv2
import os
import sys
from pathlib import Path
from datetime import datetime
import json

# Tamil Sign Language Gestures Reference
TSL_GESTURES = {
    "வணக்கம்": "vanakkam (hello/goodbye)",
    "நன்றி": "nandri (thank you)",
    "மன்னிக்கவும்": "mannikavum (sorry)",
    "ஆம்": "aammam (yes)",
    "இல்லை": "illai (no)",
    "தயவு செய்து": "thayavu (please)",
    "உதவி": "uthai (help)",
    "அம்மா": "amma (mother)",
    "அப்பா": "appa (father)",
    "சந்தோஷ": "santhosham (happy)",
    "சோகம்": "sogam (sad)",
    "கோபம்": "gopam (angry)",
    "தண்ணீர்": "thanneer (water)",
    "உணவு": "unavu (food)",
    "பால்": "paal (milk)",
    "தலை": "thalai (head)",
    "கண்": "kan (eye)",
    "காது": "kaathu (ear)",
    "வாய்": "vai (mouth)",
    "கை": "kai (hand)",
}

class TSLDataCollector:
    def __init__(self, base_path="tamil_sign_dataset"):
        self.base_path = base_path
        self.create_base_folders()
        self.stats = {}
        
    def create_base_folders(self):
        """Create base dataset folder structure"""
        Path(self.base_path).mkdir(exist_ok=True)
        print(f"✓ Dataset folder: {self.base_path}")
    
    def create_gesture_folder(self, gesture_name):
        """Create folder for specific gesture"""
        gesture_folder = os.path.join(self.base_path, gesture_name)
        Path(gesture_folder).mkdir(parents=True, exist_ok=True)
        return gesture_folder
    
    def collect_gesture_data(self, gesture_name, gesture_tamil=None, num_images=500, 
                             include_variations=True):
        """
        Collect images for a specific gesture
        
        Args:
            gesture_name (str): English name of gesture
            gesture_tamil (str): Tamil name of gesture
            num_images (int): Target number of images
            include_variations (bool): Collect different angles/distances
        """
        gesture_folder = self.create_gesture_folder(gesture_name)
        
        cap = cv2.VideoCapture(0)
        if not cap.isOpened():
            print("✗ Error: Could not open webcam")
            return
        
        # Set camera properties
        cap.set(cv2.CAP_PROP_FRAME_WIDTH, 1280)
        cap.set(cv2.CAP_PROP_FRAME_HEIGHT, 720)
        cap.set(cv2.CAP_PROP_FPS, 30)
        
        print("\n" + "="*70)
        print(f"  COLLECTING DATA FOR: {gesture_name}")
        if gesture_tamil:
            print(f"  Tamil: {gesture_tamil}")
        print("="*70)
        print(f"\n📸 Target: {num_images} images")
        print("Controls:")
        print("  SPACE   - Capture image")
        print("  A       - Auto-capture (5 sec burst)")
        print("  L       - Toggle lighting mode")
        print("  Q       - Finish gesture")
        print("  ESC     - Exit completely\n")
        
        captured_count = 0
        frame_count = 0
        auto_capture_mode = False
        auto_capture_counter = 0
        lighting_mode = 0
        
        while captured_count < num_images:
            ret, frame = cap.read()
            if not ret:
                print("✗ Error: Could not read frame")
                break
            
            # Flip for mirror effect
            frame = cv2.flip(frame, 1)
            h, w = frame.shape[:2]
            
            # Apply lighting effects
            if lighting_mode == 1:
                # Increase brightness
                frame = cv2.convertScaleAbs(frame, alpha=1.3, beta=30)
            elif lighting_mode == 2:
                # Decrease brightness
                frame = cv2.convertScaleAbs(frame, alpha=0.8, beta=-20)
            
            # Add guide overlays
            # Center cross
            cv2.line(frame, (w//2-30, h//2), (w//2+30, h//2), (0, 255, 0), 1)
            cv2.line(frame, (w//2, h//2-30), (w//2, h//2+30), (0, 255, 0), 1)
            
            # Hand position guidelines
            cv2.rectangle(frame, (w//4, h//4), (3*w//4, 3*h//4), (100, 100, 100), 1)
            
            # Add text information
            cv2.putText(frame, f"Gesture: {gesture_name}", (10, 30),
                       cv2.FONT_HERSHEY_SIMPLEX, 0.8, (0, 255, 0), 2)
            cv2.putText(frame, f"Captured: {captured_count}/{num_images}", (10, 70),
                       cv2.FONT_HERSHEY_SIMPLEX, 0.8, (0, 255, 0), 2)
            cv2.putText(frame, f"Frames: {frame_count}", (10, 110),
                       cv2.FONT_HERSHEY_SIMPLEX, 0.7, (100, 100, 255), 2)
            
            if lighting_mode > 0:
                mode_text = ["Normal", "Bright", "Dark"][lighting_mode]
                cv2.putText(frame, f"Lighting: {mode_text}", (10, 150),
                           cv2.FONT_HERSHEY_SIMPLEX, 0.6, (255, 100, 0), 2)
            
            # Show progress bar
            progress = int((captured_count / num_images) * 200)
            cv2.rectangle(frame, (10, h-30), (10+progress, h-10), (0, 255, 0), -1)
            cv2.rectangle(frame, (10, h-30), (210, h-10), (200, 200, 200), 2)
            
            cv2.imshow(f"Tamil Sign Language - {gesture_name}", frame)
            
            key = cv2.waitKey(1) & 0xFF
            
            if key == ord(' '):  # Space to capture
                filename = f"{gesture_name}_{captured_count+1:04d}.jpg"
                filepath = os.path.join(gesture_folder, filename)
                cv2.imwrite(filepath, frame, [cv2.IMWRITE_JPEG_QUALITY, 90])
                captured_count += 1
                print(f"  ✓ {captured_count}: {filename}")
                auto_capture_mode = False
            
            elif key == ord('a'):  # Auto-capture mode
                auto_capture_mode = True
                auto_capture_counter = 0
                print("  📸 Auto-capture mode: 5 second burst")
            
            elif key == ord('l'):  # Toggle lighting
                lighting_mode = (lighting_mode + 1) % 3
                print(f"  💡 Lighting: {['Normal', 'Bright', 'Dark'][lighting_mode]}")
            
            elif key == ord('q'):  # Quit gesture
                break
            
            elif key == 27:  # ESC to exit completely
                cap.release()
                cv2.destroyAllWindows()
                print("\n✗ Collection cancelled")
                sys.exit()
            
            # Auto-capture logic
            if auto_capture_mode:
                auto_capture_counter += 1
                if auto_capture_counter % 6 == 0:  # Capture every ~6 frames (~5fps)
                    if captured_count < num_images:
                        filename = f"{gesture_name}_{captured_count+1:04d}.jpg"
                        filepath = os.path.join(gesture_folder, filename)
                        cv2.imwrite(filepath, frame, [cv2.IMWRITE_JPEG_QUALITY, 90])
                        captured_count += 1
                        print(f"  ✓ {captured_count}: {filename} (auto)")
                
                if auto_capture_counter > 300:  # 10 seconds max
                    auto_capture_mode = False
                    print("  ✓ Auto-capture complete")
            
            frame_count += 1
        
        cap.release()
        cv2.destroyAllWindows()
        
        # Save statistics
        self.stats[gesture_name] = captured_count
        print(f"\n✓ Completed: {captured_count} images for '{gesture_name}'")
        print(f"  Saved to: {gesture_folder}\n")
        
        return captured_count
    
    def collect_all_gestures(self):
        """Interactive collection for all gestures"""
        print("\n" + "="*70)
        print("  TAMIL SIGN LANGUAGE DATA COLLECTION TOOL")
        print("="*70)
        print("\nAvailable Gestures:")
        for i, (tamil, english) in enumerate(TSL_GESTURES.items(), 1):
            print(f"  {i:2d}. {english:30s} ({tamil})")
        print("\n")
        
        while True:
            choice = input("Enter gesture number (or 'done' to finish): ").strip()
            
            if choice.lower() == 'done':
                break
            
            try:
                idx = int(choice) - 1
                tamil_name, english_desc = list(TSL_GESTURES.items())[idx]
                gesture_name = english_desc.split('(')[0].strip()
                
                num_images = input(f"Number of images for '{gesture_name}' (default 500): ")
                num_images = int(num_images) if num_images else 500
                
                self.collect_gesture_data(gesture_name, tamil_name, num_images)
                
            except (ValueError, IndexError):
                print("Invalid input. Please try again.\n")
    
    def collect_custom_gesture(self, gesture_name, num_images=500):
        """Collect data for custom gesture"""
        self.collect_gesture_data(gesture_name, None, num_images)
    
    def list_collected_data(self):
        """List all collected gesture data"""
        if not os.path.exists(self.base_path) or not os.listdir(self.base_path):
            print("No dataset found yet")
            return
        
        print("\n" + "="*70)
        print("  COLLECTED GESTURE DATA SUMMARY")
        print("="*70 + "\n")
        
        total_images = 0
        gestures = []
        
        for gesture in sorted(os.listdir(self.base_path)):
            gesture_path = os.path.join(self.base_path, gesture)
            if os.path.isdir(gesture_path):
                image_count = len([f for f in os.listdir(gesture_path) 
                                  if f.lower().endswith(('.jpg', '.png'))])
                gestures.append((gesture, image_count))
                total_images += image_count
                
                # Status indicators
                if image_count >= 500:
                    status = "✓✓"  # Excellent
                elif image_count >= 300:
                    status = "✓ "  # Good
                elif image_count >= 100:
                    status = "⚠ "  # Fair
                else:
                    status = "✗ "  # Poor
                
                print(f"{status} {gesture:25s} - {image_count:4d} images")
        
        print("\n" + "-"*70)
        print(f"Total Gestures: {len(gestures):2d}")
        print(f"Total Images:   {total_images:5d}")
        print(f"Average/Gesture:{total_images//len(gestures) if gestures else 0:5d}")
        
        data_ready = sum(1 for _, count in gestures if count >= 300)
        print(f"Ready for Train:{data_ready:2d} gestures")
        print("="*70 + "\n")
        
        return {
            'total_images': total_images,
            'total_gestures': len(gestures),
            'gestures': gestures
        }
    
    def export_stats(self, filename="collection_stats.json"):
        """Export collection statistics"""
        stats = {
            'collected_at': datetime.now().isoformat(),
            'total_images': sum(self.stats.values()),
            'gestures': self.stats
        }
        
        filepath = os.path.join(self.base_path, filename)
        with open(filepath, 'w') as f:
            json.dump(stats, f, indent=2)
        
        print(f"✓ Statistics saved to: {filepath}")

def main():
    """Main entry point"""
    print("\n🟠 TAMIL SIGN LANGUAGE DATA COLLECTION 🟠\n")
    
    collector = TSLDataCollector()
    
    if len(sys.argv) > 1:
        command = sys.argv[1].lower()
        
        if command == "list":
            collector.list_collected_data()
        
        elif command == "collect":
            if len(sys.argv) > 2:
                gesture = sys.argv[2]
                num = int(sys.argv[3]) if len(sys.argv) > 3 else 500
                collector.collect_custom_gesture(gesture, num)
            else:
                print("Usage: python collect_tsl_data.py collect <gesture_name> [num_images]")
        
        elif command == "interactive":
            collector.collect_all_gestures()
            collector.list_collected_data()
            collector.export_stats()
        
        else:
            print("Commands:")
            print("  interactive    - Interactive gesture collection")
            print("  list           - Show collected data")
            print("  collect <name> - Collect specific gesture")
    else:
        collector.collect_all_gestures()
        collector.list_collected_data()
        collector.export_stats()

if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        print("\n\n✗ Collection interrupted by user")
        sys.exit(0)
