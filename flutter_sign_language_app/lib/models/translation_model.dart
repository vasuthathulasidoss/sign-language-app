const Map<String, Map<String, String>> gestureTranslations = {
  'hello': {'en': 'Hello', 'ta': 'வணக்கம்'},
  'thank_you': {'en': 'Thank You', 'ta': 'நன்றி'},
  'please': {'en': 'Please', 'ta': 'தயவுசெய்து'},
  'yes': {'en': 'Yes', 'ta': 'ஆம்'},
  'no': {'en': 'No', 'ta': 'இல்லை'},
  'sorry': {'en': 'Sorry', 'ta': 'மன்னிக்கவும்'},
  'good_morning': {'en': 'Good Morning', 'ta': 'காலை வணக்கம்'},
  'good_night': {'en': 'Good Night', 'ta': 'இரவு வணக்கம்'},
  'how_are_you': {'en': 'How are you?', 'ta': 'நீ எப்படி இருக்கிறாய்?'},
  'my_name_is': {'en': 'My name is', 'ta': 'என் பெயர்'},
  'what_is_your_name': {'en': 'What is your name?', 'ta': 'உன் பெயர் என்ன?'},
  'nice_to_meet_you': {
    'en': 'Nice to meet you',
    'ta': 'உன்னை சந்திப்பது மகிழ்ச்சி'
  },
  'i_love_you': {'en': 'I love you', 'ta': 'நான் உன்னை காதலிக்கிறேன்'},
  'mom': {'en': 'Mom', 'ta': 'அம்மா'},
  'dad': {'en': 'Dad', 'ta': 'அப்பா'},
  'sister': {'en': 'Sister', 'ta': 'சகோதரி'},
  'brother': {'en': 'Brother', 'ta': 'சகோதரன்'},
  'happy': {'en': 'Happy', 'ta': 'மகிழ்ச்சி'},
  'sad': {'en': 'Sad', 'ta': 'வருத்தம்'},
  'angry': {'en': 'Angry', 'ta': 'கோபம்'},
  'tired': {'en': 'Tired', 'ta': 'களைப்பு'},
  'hungry': {'en': 'Hungry', 'ta': 'பசி'},
  'thirsty': {'en': 'Thirsty', 'ta': 'தாகம்'},
  'one': {'en': 'One', 'ta': 'ஒன்று'},
  'two': {'en': 'Two', 'ta': 'இரண்டு'},
  'three': {'en': 'Three', 'ta': 'மூன்று'},
  'four': {'en': 'Four', 'ta': 'நான்கு'},
  'five': {'en': 'Five', 'ta': 'ஐந்து'},
  'love': {'en': 'Love', 'ta': 'காதல்'},
  'help': {'en': 'Help', 'ta': 'உதவி'},
};

String getTranslation(String key, String language) {
  return gestureTranslations[key]?[language] ?? key;
}
