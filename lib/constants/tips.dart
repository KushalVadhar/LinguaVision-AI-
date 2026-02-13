class AppTips {
  static const List<String> learningTips = [
    'Repeat new words out loud to build muscle memory in your tongue.',
    'Label objects in your house to immerse yourself in the language daily.',
    'Look up a local dish to understand the flavors behind the words.',
    'Use new words in a simple sentence to anchor them in your mind.',
    'Set your phone\'s language to your target to learn technical vocabulary instantly.',
    'Record yourself speaking and compare it to native speakers to refine your accent.',
    'Listen to popular music in your target language to catch natural slang.',
    'Visualize the object while saying the word to create a stronger mental link.',
  ];

  static String getRandomTip() {
    return (learningTips..shuffle()).first;
  }
}
