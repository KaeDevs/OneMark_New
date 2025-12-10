import 'question_model.dart';

class TestQuestionBank {
  static List<Question> questions({
    String board = 'samacheer',
    String standard = '10',
    String subject = 'physics',
    String lesson = 'lesson1',
  }) {
    // Build canonical IDs {board}_{standard}_{subject}_{lesson}_{index}
    List<Question> listFor(String subj, List<Question> qs) => qs
        .asMap()
        .entries
        .map((e) => Question(
              id: '${board}_${standard}_${subj}_${lesson}_${e.key + 1}',
              prompt: e.value.prompt,
              options: e.value.options,
              correctIndex: e.value.correctIndex,
            ))
        .toList();

    final physics = [
      Question(id: '', prompt: 'Which planet is known as the Red Planet?', options: ['Venus', 'Mars', 'Jupiter', 'Saturn'], correctIndex: 1),
      Question(id: '', prompt: 'Which organ pumps blood?', options: ['Lungs', 'Heart', 'Liver', 'Kidney'], correctIndex: 1),
    ];
    final chemistry = [
      Question(id: '', prompt: 'The chemical symbol for water is?', options: ['H2O', 'O2', 'CO2', 'NaCl'], correctIndex: 0),
    ];
    final math = [
      Question(id: '', prompt: 'What is 2 + 2?', options: ['3', '4', '5', '22'], correctIndex: 1),
      Question(id: '', prompt: 'Area of a square with side 4 is?', options: ['8', '12', '16', '24'], correctIndex: 2),
      Question(id: '', prompt: 'Pick the even number', options: ['7', '11', '14', '21'], correctIndex: 2),
    ];
    final biology = [
      Question(id: '', prompt: 'Which of these is a mammal?', options: ['Crocodile', 'Shark', 'Whale', 'Eagle'], correctIndex: 2),
    ];
    final history = [
      Question(id: '', prompt: 'Select the prime number', options: ['4', '6', '9', '11'], correctIndex: 3),
      Question(id: '', prompt: 'Pick the color of the sky on a clear day', options: ['Blue', 'Green', 'Yellow', 'Red'], correctIndex: 0),
    ];

    switch (subject) {
      case 'physics':
        return listFor('physics', physics);
      case 'chemistry':
        return listFor('chemistry', chemistry);
      case 'math':
      case 'mathematics':
        return listFor('math', math);
      case 'biology':
        return listFor('biology', biology);
      case 'history':
        return listFor('history', history);
      default:
        // default to physics set
        return listFor('physics', physics);
    }
  }
}
