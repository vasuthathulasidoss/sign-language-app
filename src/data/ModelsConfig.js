// Pre-trained Models Configuration
export const TRAINED_MODELS = {
  default: {
    id: "default",
    name: "Default Model",
    path: "/sign_language_recognizer_25-04-2023.task",
    language: "English",
    accuracy: "~80%",
    gestures: 30,
    size: "2.5 MB",
    description: "General gesture recognition model"
  },
  tamil_basic: {
    id: "tamil_basic",
    name: "Tamil Basic",
    path: "/models/tamil_basic.task",
    language: "Tamil",
    accuracy: "~75%",
    gestures: 20,
    size: "2.0 MB",
    description: "Basic Tamil sign language gestures"
  },
  tamil_intermediate: {
    id: "tamil_intermediate",
    name: "Tamil Intermediate",
    path: "/models/tamil_intermediate.task",
    language: "Tamil",
    accuracy: "~85%",
    gestures: 50,
    size: "4.0 MB",
    description: "50 common Tamil gestures"
  },
  tamil_advanced: {
    id: "tamil_advanced",
    name: "Tamil Advanced",
    path: "/models/tamil_advanced.task",
    language: "Tamil",
    accuracy: "~92%",
    gestures: 100,
    size: "6.5 MB",
    description: "100+ Tamil gestures with high accuracy"
  },
  mixed_bilingual: {
    id: "mixed_bilingual",
    name: "English + Tamil",
    path: "/models/mixed_bilingual.task",
    language: "Bilingual",
    accuracy: "~88%",
    gestures: 80,
    size: "7.0 MB",
    description: "Mixed English and Tamil gestures"
  }
};

export const getModelInfo = (modelId) => {
  return TRAINED_MODELS[modelId] || TRAINED_MODELS.default;
};

export const getAllModels = () => {
  return Object.values(TRAINED_MODELS);
};
