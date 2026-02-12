import React, { useState, useRef, useEffect, useCallback } from "react";
import "./Detect.css";
import { v4 as uuidv4 } from "uuid";
import { FilesetResolver, GestureRecognizer } from "@mediapipe/tasks-vision";
import {
  drawConnectors,
  drawLandmarks,
} from "@mediapipe/drawing_utils";

import { HAND_CONNECTIONS } from "@mediapipe/hands";

import Webcam from "react-webcam";
import { SignImageData } from "../../data/SignImageData";
import { useDispatch, useSelector } from "react-redux";
import { addSignData } from "../../redux/actions/signdataaction";
import ProgressBar from "./ProgressBar/ProgressBar";
import { getTamilTranslation, speakTamil } from "../../data/TamilTranslation";
import { TRAINED_MODELS } from "../../data/ModelsConfig";

let startTime = "";

const Detect = () => {
  const webcamRef = useRef(null);
  const canvasRef = useRef(null);
  const [webcamRunning, setWebcamRunning] = useState(false);
  const [gestureOutput, setGestureOutput] = useState("");
  const [gestureRecognizer, setGestureRecognizer] = useState(null);
  const [runningMode, setRunningMode] = useState("IMAGE");
  const [progress, setProgress] = useState(0);
  const [voiceEnabled, setVoiceEnabled] = useState(true);
  const [language, setLanguage] = useState("english");
  const [displayText, setDisplayText] = useState("");
  const [selectedModel, setSelectedModel] = useState("default");
  const [isSpeaking, setIsSpeaking] = useState(false);

  const requestRef = useRef();
  const lastSpokenRef = useRef("");
  const speechTimeoutRef = useRef(null);

  const [detectedData, setDetectedData] = useState([]);

  const user = useSelector((state) => state.auth?.user);

  const { accessToken } = useSelector((state) => state.auth);

  const dispatch = useDispatch();

  const [currentImage, setCurrentImage] = useState(null);

  const speakGesture = useCallback((gesture) => {
    if (!voiceEnabled || !gesture) return;

    if (lastSpokenRef.current === gesture) return;

    if (speechTimeoutRef.current) {
      clearTimeout(speechTimeoutRef.current);
    }

    try {
      setIsSpeaking(true);
      let textToSpeak = gesture;
      
      if (language === "tamil") {
        textToSpeak = getTamilTranslation(gesture);
        speakTamil(textToSpeak);
      } else {
        window.speechSynthesis.cancel();
        const utterance = new SpeechSynthesisUtterance(gesture);
        utterance.rate = 1;
        utterance.pitch = 1;
        utterance.volume = 1;
        utterance.onend = () => {
          setIsSpeaking(false);
        };
        window.speechSynthesis.speak(utterance);
      }
      
      lastSpokenRef.current = gesture;

      speechTimeoutRef.current = setTimeout(() => {
        lastSpokenRef.current = "";
        setIsSpeaking(false);
      }, 2000);
    } catch (error) {
      console.error("Text-to-speech error:", error);
      setIsSpeaking(false);
    }
  }, [voiceEnabled, language]);

  useEffect(() => {
    let intervalId;
    if (webcamRunning) {
      intervalId = setInterval(() => {
        const randomIndex = Math.floor(Math.random() * SignImageData.length);
        const randomImage = SignImageData[randomIndex];
        setCurrentImage(randomImage);
      }, 5000);
    }
    return () => clearInterval(intervalId);
  }, [webcamRunning]);

  useEffect(() => {
    return () => {
      window.speechSynthesis.cancel();
      if (speechTimeoutRef.current) {
        clearTimeout(speechTimeoutRef.current);
      }
    };
  }, []);

  if (
    process.env.NODE_ENV === "development" ||
    process.env.NODE_ENV === "production"
  ) {
    console.log = function () {};
  }

  const predictWebcam = useCallback(() => {
    if (runningMode === "IMAGE") {
      setRunningMode("VIDEO");
      gestureRecognizer.setOptions({ runningMode: "VIDEO" });
    }

    let nowInMs = Date.now();
    const results = gestureRecognizer.recognizeForVideo(
      webcamRef.current.video,
      nowInMs
    );

    const canvasCtx = canvasRef.current.getContext("2d");
    canvasCtx.save();
    canvasCtx.clearRect(
      0,
      0,
      canvasRef.current.width,
      canvasRef.current.height
    );

    const videoWidth = webcamRef.current.video.videoWidth;
    const videoHeight = webcamRef.current.video.videoHeight;

    // Set video width
    webcamRef.current.video.width = videoWidth;
    webcamRef.current.video.height = videoHeight;

    // Set canvas height and width
    canvasRef.current.width = videoWidth;
    canvasRef.current.height = videoHeight;

    // Draw the results on the canvas, if any.
    if (results.landmarks) {
      for (const landmarks of results.landmarks) {
        drawConnectors(canvasCtx, landmarks, HAND_CONNECTIONS, {
          color: "#00FF00",
          lineWidth: 5,
        });

        drawLandmarks(canvasCtx, landmarks, { color: "#FF0000", lineWidth: 2 });
      }
    }
    if (results.gestures.length > 0) {
      const detectedGesture = results.gestures[0][0].categoryName;
      const displayGesture = language === "tamil" ? getTamilTranslation(detectedGesture) : detectedGesture;
      
      setDetectedData((prevData) => [
        ...prevData,
        {
          SignDetected: detectedGesture,
        },
      ]);
      setGestureOutput(displayGesture);
      setDisplayText(displayGesture);
      setProgress(Math.round(parseFloat(results.gestures[0][0].score) * 100));
      speakGesture(detectedGesture);
    } else {
      setGestureOutput("");
      setDisplayText("");
      setProgress("");
    }

    if (webcamRunning === true) {
      requestRef.current = requestAnimationFrame(predictWebcam);
    }
  }, [webcamRunning, runningMode, gestureRecognizer, setGestureOutput, speakGesture]);

  const animate = useCallback(() => {
    requestRef.current = requestAnimationFrame(animate);
    predictWebcam();
  }, [predictWebcam]);

  const enableCam = useCallback(() => {
    if (!gestureRecognizer) {
      alert("Please wait for gestureRecognizer to load");
      return;
    }

    if (webcamRunning === true) {
      setWebcamRunning(false);
      cancelAnimationFrame(requestRef.current);
      setCurrentImage(null);

      const endTime = new Date();

      const timeElapsed = (
        (endTime.getTime() - startTime.getTime()) /
        1000
      ).toFixed(2);

      // Remove empty values
      const nonEmptyData = detectedData.filter(
        (data) => data.SignDetected !== "" && data.DetectedScore !== ""
      );

      //to filter continous same signs in an array
      const resultArray = [];
      let current = nonEmptyData[0];

      for (let i = 1; i < nonEmptyData.length; i++) {
        if (nonEmptyData[i].SignDetected !== current.SignDetected) {
          resultArray.push(current);
          current = nonEmptyData[i];
        }
      }

      resultArray.push(current);

      //calculate count for each repeated sign
      const countMap = new Map();

      for (const item of resultArray) {
        const count = countMap.get(item.SignDetected) || 0;
        countMap.set(item.SignDetected, count + 1);
      }

      const sortedArray = Array.from(countMap.entries()).sort(
        (a, b) => b[1] - a[1]
      );

      const outputArray = sortedArray
        .slice(0, 5)
        .map(([sign, count]) => ({ SignDetected: sign, count }));

      // object to send to action creator
      const data = {
        signsPerformed: outputArray,
        id: uuidv4(),
        username: user?.name,
        userId: user?.userId,
        createdAt: String(endTime),
        secondsSpent: Number(timeElapsed),
      };

      dispatch(addSignData(data));
      setDetectedData([]);
    } else {
      setWebcamRunning(true);
      startTime = new Date();
      requestRef.current = requestAnimationFrame(animate);
    }
  }, [
    webcamRunning,
    gestureRecognizer,
    animate,
    detectedData,
    user?.name,
    user?.userId,
    dispatch,
  ]);

  useEffect(() => {
    async function loadGestureRecognizer() {
      try {
        console.log("Loading gesture recognizer...");
        const vision = await FilesetResolver.forVisionTasks(
          "https://cdn.jsdelivr.net/npm/@mediapipe/tasks-vision@latest/wasm"
        );
        
        const modelPath = `${window.location.origin}/sign_language_recognizer_25-04-2023.task`;
        console.log("Model path:", modelPath);
        
        const recognizer = await GestureRecognizer.createFromOptions(vision, {
          baseOptions: {
            modelAssetPath: modelPath,
          },
          numHands: 2,
          runningMode: runningMode,
        });
        
        console.log("Gesture recognizer loaded successfully");
        setGestureRecognizer(recognizer);
      } catch (error) {
        console.error("Error loading gesture recognizer:", error);
        alert("Failed to load gesture recognizer: " + error.message);
      }
    }
    loadGestureRecognizer();
  }, [runningMode]);

  return (
    <>
      <div className="signlang_detection-container">
        <>
          <div style={{ position: "relative" }}>
            <Webcam
              audio={false}
              ref={webcamRef}
              // screenshotFormat="image/jpeg"
              className="signlang_webcam"
            />

            <canvas ref={canvasRef} className="signlang_canvas" />

            <div className="signlang_data-container">
              {/* Control Panel */}
              <div className="control_panel">
                <button onClick={enableCam} style={{
                  background: webcamRunning ? 
                    "linear-gradient(135deg, #FF6347 0%, #DC143C 100%)" : 
                    "linear-gradient(135deg, #00D084 0%, #00A86B 100%)",
                  color: "white",
                  border: "none",
                  padding: "12px 25px",
                  borderRadius: "25px",
                  fontWeight: "bold",
                  cursor: "pointer",
                  minWidth: "120px"
                }}>
                  {webcamRunning ? "⏹ Stop" : "▶ Start"}
                </button>
                
                <button 
                  className={`voice_button ${voiceEnabled ? "enabled" : "disabled"}`}
                  onClick={() => setVoiceEnabled(!voiceEnabled)}
                >
                  {voiceEnabled ? "🔊 Voice ON" : "🔇 Voice OFF"}
                </button>

                <button 
                  className={`language_button ${language === "tamil" ? "tamil" : ""}`}
                  onClick={() => setLanguage(language === "english" ? "tamil" : "english")}
                >
                  🌐 {language === "english" ? "ENGLISH" : "TAMIL"}
                </button>
              </div>

              {/* Model Selector */}
              <div className="model_selector">
                <select value={selectedModel} onChange={(e) => setSelectedModel(e.target.value)}>
                  {Object.entries(TRAINED_MODELS).map(([key, model]) => (
                    <option key={key} value={key}>
                      {model.name} ({model.accuracy} - {model.gestures} gestures)
                    </option>
                  ))}
                </select>
              </div>

              {/* Enhanced Gesture Output Display */}
              {gestureOutput && (
                <div className="gesture_output_card">
                  <h3>🎯 Detected Sign</h3>
                  <div className="detected_text">{gestureOutput}</div>
                  <div className="language_badge">
                    {language === "english" ? "ENGLISH" : "தமிழ் (TAMIL)"}
                  </div>
                  {progress && (
                    <div className="accuracy_display">
                      ✓ Confidence: {progress}%
                    </div>
                  )}
                  {isSpeaking && (
                    <div className="voice_speaking">
                      <span>Playing voice:</span>
                      <span className="voice_dot"></span>
                      <span className="voice_dot"></span>
                      <span className="voice_dot"></span>
                    </div>
                  )}
                </div>
              )}

              {/* Empty State */}
              {!gestureOutput && (
                <div className="text_display_box">
                  <p>👋 Make a gesture to get started...</p>
                </div>
              )}

              {/* Progress Bar */}
              {progress && <ProgressBar progress={progress} />}
            </div>
          </div>

          <div className="signlang_imagelist-container">
            <h2 className="gradient__text">Image</h2>

            <div className="signlang_image-div">
              {currentImage ? (
                <img src={currentImage.url} alt={`img ${currentImage.id}`} />
              ) : (
                <h3 className="gradient__text">
                  Click on the Start Button <br /> to practice with Images
                </h3>
              )}
            </div>
          </div>
        </>
      </div>
    </>
  );
};

export default Detect;
