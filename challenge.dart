void main(){
  Quiz myQuiz = Quiz();

  Question q1 = Question(
   title: 'What is the capital of cambodia?',
   choices: ['battambang','svayrieng','phnompenh'],
   goodChoice: 'phnompenh'
  );

  Question q2 = Question(
    title: 'what is 2+2?',
    choices: ['4','2','6'],
    goodChoice: '4');

  Answer a1 = Answer(answerChoice: 'phnompenh', question: q1);
  myQuiz.addAnswer(a1);
  Answer a2 = Answer(answerChoice: '6', question: q2);
  myQuiz.addAnswer(a2);

  print('Your score:${myQuiz.getScore()}');
  print('Question 1: ${a1.isGoodAnswer ? 'correct':'wrong'}');
  print('Question 2: ${a2.isGoodAnswer ? 'correct' : 'wrong'}');
}
class Quiz{
  List<Answer> _answer = [];


  void addAnswer(Answer answer){
    _answer.add(answer);
  }

  int getScore(){
    int score = 0;
    for(var answer in _answer){
      if(answer.isGoodAnswer){
        score++;
      }
    }return score;
  }
}
class Question{
  String title;
  List <String> choices;
  String goodChoice;

  Question({
    required this.title, 
    required this.choices,
    required this.goodChoice});

}
class Answer{
  String answerChoice;
  bool isGoodAnswer;
  Question question;

  Answer({required this.answerChoice, required this.question}) : isGoodAnswer = (answerChoice == question.goodChoice);
  
}