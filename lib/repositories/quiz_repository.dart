import '../models/question.dart';

class QuizRepository {
  List<Question> getQuestions(String category) {
    final allQuestions = [
      // ================= Flutter Questions =================
      const Question(
        category: 'Flutter',
        text: 'Which programming language is Flutter built on?',
        options: ['Java', 'Kotlin', 'Dart', 'Swift'],
        correctOption: 'Dart',
      ),
      const Question(
        category: 'Flutter',
        text: 'What is the primary widget used to display lists in Flutter?',
        options: ['Column', 'Row', 'ListView', 'Stack'],
        correctOption: 'ListView',
      ),
      const Question(
        category: 'Flutter',
        text: 'Which company developed Flutter?',
        options: ['Apple', 'Google', 'Microsoft', 'Facebook'],
        correctOption: 'Google',
      ),
      const Question(
        category: 'Flutter',
        text: 'Which widget is used for immutable layouts in Flutter?',
        options: [
          'StatelessWidget',
          'StatefulWidget',
          'InheritedWidget',
          'Container',
        ],
        correctOption: 'StatelessWidget',
      ),
      const Question(
        category: 'Flutter',
        text: 'Which widget allows UI updates when state changes?',
        options: ['StatelessWidget', 'StatefulWidget', 'Container', 'Scaffold'],
        correctOption: 'StatefulWidget',
      ),
      const Question(
        category: 'Flutter',
        text: 'Which method is called when a StatefulWidget is first created?',
        options: ['build()', 'initState()', 'dispose()', 'setState()'],
        correctOption: 'initState()',
      ),
      const Question(
        category: 'Flutter',
        text: 'Which command creates a new Flutter project?',
        options: [
          'flutter start',
          'flutter create',
          'flutter init',
          'flutter build',
        ],
        correctOption: 'flutter create',
      ),
      const Question(
        category: 'Flutter',
        text: 'Which widget provides basic visual layout structure in Flutter?',
        options: ['Scaffold', 'MaterialApp', 'Container', 'Padding'],
        correctOption: 'Scaffold',
      ),
      const Question(
        category: 'Flutter',
        text:
            'Which Flutter widget is used to add space around another widget?',
        options: ['Expanded', 'Padding', 'SizedBox', 'Align'],
        correctOption: 'Padding',
      ),
      const Question(
        category: 'Flutter',
        text:
            'Which state management solution is developed by the Flutter team?',
        options: ['Provider', 'Bloc', 'Riverpod', 'Redux'],
        correctOption: 'Provider',
      ),

      // ================= iOS Questions =================
      const Question(
        category: 'iOS',
        text:
            'What is the primary programming language for modern iOS development?',
        options: ['Objective-C', 'Swift', 'C++', 'Python'],
        correctOption: 'Swift',
      ),
      const Question(
        category: 'iOS',
        text: 'What IDE is primarily used for iOS development?',
        options: ['Android Studio', 'Xcode', 'Visual Studio', 'IntelliJ'],
        correctOption: 'Xcode',
      ),
      const Question(
        category: 'iOS',
        text: 'Which framework is used for building modern iOS UIs?',
        options: ['UIKit', 'SwiftUI', 'AppKit', 'CoreGraphics'],
        correctOption: 'SwiftUI',
      ),
      const Question(
        category: 'iOS',
        text: 'What is the name of the package manager by Apple for Swift?',
        options: ['CocoaPods', 'Carthage', 'Swift Package Manager', 'NPM'],
        correctOption: 'Swift Package Manager',
      ),
      const Question(
        category: 'iOS',
        text: 'Which pattern is commonly used for iOS app architecture?',
        options: ['MVC', 'MVP', 'MVVM', 'VIPER'],
        correctOption: 'MVC',
      ),
      const Question(
        category: 'iOS',
        text:
            'Which framework handles touch-based UI components in traditional iOS apps?',
        options: ['UIKit', 'SwiftUI', 'CoreData', 'Combine'],
        correctOption: 'UIKit',
      ),
      const Question(
        category: 'iOS',
        text:
            'Which database framework is commonly used in iOS for persistence?',
        options: ['Realm', 'CoreData', 'SQLite', 'Firebase'],
        correctOption: 'CoreData',
      ),
      const Question(
        category: 'iOS',
        text:
            'Which tool is used to manage app dependencies in older iOS projects?',
        options: ['CocoaPods', 'Gradle', 'NPM', 'Maven'],
        correctOption: 'CocoaPods',
      ),
      const Question(
        category: 'iOS',
        text: 'Which keyword is used to declare a constant in Swift?',
        options: ['var', 'let', 'const', 'final'],
        correctOption: 'let',
      ),
      const Question(
        category: 'iOS',
        text: 'Which framework is used for reactive programming in Swift?',
        options: ['Combine', 'RxSwift', 'SwiftUI', 'CoreAnimation'],
        correctOption: 'Combine',
      ),

      // ================= Android Questions =================
      const Question(
        category: 'Android',
        text:
            'Which language is currently the official language for Android development?',
        options: ['Java', 'C++', 'Kotlin', 'Dart'],
        correctOption: 'Kotlin',
      ),
      const Question(
        category: 'Android',
        text:
            'What is the name of the modern declarative UI toolkit for Android?',
        options: ['XML Layouts', 'Jetpack Compose', 'SwiftUI', 'Flutter'],
        correctOption: 'Jetpack Compose',
      ),
      const Question(
        category: 'Android',
        text:
            'Which file contains all the essential details about an Android app?',
        options: [
          'build.gradle',
          'AndroidManifest.xml',
          'settings.gradle',
          'main.xml',
        ],
        correctOption: 'AndroidManifest.xml',
      ),
      const Question(
        category: 'Android',
        text: 'What is the primary IDE used for Android development?',
        options: ['Eclipse', 'IntelliJ IDEA', 'Android Studio', 'Xcode'],
        correctOption: 'Android Studio',
      ),
      const Question(
        category: 'Android',
        text: 'Which component represents a single screen in Android?',
        options: [
          'Activity',
          'Service',
          'BroadcastReceiver',
          'ContentProvider',
        ],
        correctOption: 'Activity',
      ),
      const Question(
        category: 'Android',
        text: 'Which Android component runs in the background without UI?',
        options: ['Activity', 'Fragment', 'Service', 'Intent'],
        correctOption: 'Service',
      ),
      const Question(
        category: 'Android',
        text:
            'Which file defines UI layouts in traditional Android development?',
        options: ['Kotlin File', 'Java File', 'XML File', 'Gradle File'],
        correctOption: 'XML File',
      ),
      const Question(
        category: 'Android',
        text: 'Which architecture component helps manage UI-related data?',
        options: ['ViewModel', 'Service', 'Intent', 'Adapter'],
        correctOption: 'ViewModel',
      ),
      const Question(
        category: 'Android',
        text: 'Which system is used for dependency management in Android?',
        options: ['Maven', 'Gradle', 'CocoaPods', 'NPM'],
        correctOption: 'Gradle',
      ),
      const Question(
        category: 'Android',
        text:
            'Which component is used to pass data between Android components?',
        options: ['Intent', 'Bundle', 'Fragment', 'Adapter'],
        correctOption: 'Intent',
      ),
    ];

    return allQuestions.where((q) => q.category == category).toList();
  }
}
