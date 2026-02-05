import java.util.HashMap;
import java.util.HashSet;
import ddf.minim.*;

boxContainers container;
Button check, undo, clear, play, help, exit, easy, medium, hard, back;
popUpMessage message;
PImage background;

float cX = 189; // values of the background rectangle for scrambledBoxes 
float cY1 = 341;
float cY2 = 179;
float cW = 600;
float cH = 149;
String sentence = "";
int score = 0, totalScore=0;
boolean isFirstPage, isMainPage, isSecondPage, isHelpPage;
String gameLevel;
ArrayList<String> easySentences, mediumSentences, hardSentences;
String[] sentences;
HashMap< String , HashSet<Integer> > pickedSentences;

Minim minim;
AudioPlayer errorSound, scoreSound, boxSound, buttonSound;

void setup(){
  size( 1000, 700);
  background = loadImage("images/background.png");
  
  minim = new Minim(this);
  boxSound =  minim.loadFile("data/sounds/boxSound.mp3");
  buttonSound = minim.loadFile("data/sounds/click.wav");
  errorSound = minim.loadFile("sounds/errorSound.wav");
  scoreSound = minim.loadFile("sounds/scoreSound.wav");
  
  container = new boxContainers ( 206, 362, boxSound);
  
  play = new Button("Play", 407, 403, 186, 50, #DF6589, buttonSound);
  help = new Button("Help", 407, 477, 186, 50, #DF6589, buttonSound);
  
  back = new Button("back", 458, 441, buttonSound);
  
  easy = new Button("Easy", 397, 317, 186, 50, buttonSound);
  medium = new Button( "Medium", 397, 379, 186, 50, buttonSound);
  hard = new Button("Hard", 397, 441, 186, 50, buttonSound);
  
  undo = new Button("Undo", 330, 539, buttonSound);
  clear = new Button("Clear",449, 539, buttonSound);
  check = new Button ("Check", 568, 539, buttonSound);
  exit = new Button ("Exit", 878, 619, buttonSound);
  
  message = new popUpMessage();
  
  isFirstPage = true;
  isMainPage = false;
  isSecondPage = false;
  isHelpPage = false;
  
  easySentences = new ArrayList<String>();
  mediumSentences = new ArrayList<String>();
  hardSentences = new ArrayList<String>();
  
  sentences = loadStrings("easy.txt");
  for ( String sentence: sentences){
    easySentences.add(sentence);
  }
  sentences = loadStrings("medium.txt");
  for ( String sentence: sentences){
    mediumSentences.add(sentence);
  }
  sentences = loadStrings("hard.txt");
  for ( String sentence: sentences){
    hardSentences.add(sentence);
  }
  
  pickedSentences = new HashMap< String, HashSet<Integer>>();
  pickedSentences.put("easy", new HashSet<Integer>());
  pickedSentences.put("medium", new HashSet<Integer>());
  pickedSentences.put("hard", new HashSet<Integer>());
}
void draw(){
  getPage();
  if ( isFirstPage){
    drawFirstPage();
  }else if (isHelpPage){
    drawHelpPage();
  }else if( isSecondPage){
    drawSecondPage();
  }else if (isMainPage){
    drawMainPage();
  }
  
}

void mouseReleased(){
  if ( isFirstPage){
    play.mouseReleased();
    help.mouseReleased();
  }else if (isHelpPage){
    back.mouseReleased();
  }else if ( isSecondPage){
    easy.mouseReleased();
    medium.mouseReleased();
    hard.mouseReleased();
  }
  else if ( isMainPage){
    container.mouseReleased();
    undo.mouseReleased();
    clear.mouseReleased();
    check.mouseReleased();
    exit.mouseReleased();
  }
}
void mousePressed(){
  if ( isFirstPage){
    play.mousePressed();
    help.mousePressed();
  }else if (isHelpPage){
    back.mousePressed();
  }else if ( isSecondPage){
    easy.mousePressed();
    medium.mousePressed();
    hard.mousePressed();
  }
  else if ( isMainPage){
    undo.mousePressed();
    clear.mousePressed();
    check.mousePressed();
    exit.mousePressed();
    container.mousePressed();
  }
}
boolean oneOfButtonsPressed(){// if one of the 3 buttons on the second page it return true
  return easy.mousepressed() || medium.mousepressed() || hard.mousepressed();
}
void getPage(){
  if ( isFirstPage && play.MouseReleased() && play.hovered()){
    isFirstPage= false;
    isSecondPage = true;
  }else if ( isFirstPage && help.mousepressed()){
    isHelpPage = true;
    isFirstPage = false;
  }else if ( isHelpPage && back.mousepressed()){
    isHelpPage = false;
    isFirstPage = true;
  }else if ( oneOfButtonsPressed() ){
    isSecondPage = false;
    isMainPage = true;
  }else if( isMainPage && exit.MouseReleased() && exit.hovered()){
    container.boxPositions.clear();
    container.scrambledBoxes.clear();
    container.unscrambledBoxes.clear();
    isMainPage = false;
    isFirstPage = true;
    totalScore = 0;
  }
}
void drawFirstPage(){
  background.resize(1000, 700);
  background(background);
  play.draw();
  help.draw();
}
void drawHelpPage(){
  background.resize(1000, 700);
  image(background, 0, 0);
  
  rectMode(CORNER);
  fill(#604170);
  rect(221, 161, 558, 379, 100);
  
  fill(255);
  textAlign(LEFT, TOP);
  textSize(20);
  text("1. Start by pressing play button.\n2. Choose Game Level.\n3. Order the scrambled sentence by clicking on\nword.\n4. After selecting all words, check you result.", 314, 283);
  back.draw();
}
void drawSecondPage(){
  noStroke();
  background(#DF6589);
  fill(#604170);
  rect(221, 185, 558, 379,100);
  
  fill(255);
  textAlign(CENTER, TOP);
  textSize(35);
  text("Choose Game Level", 490, 227);
  easy.draw();
  medium.draw();
  hard.draw();
  
  
}
void drawMainPage(){
  if ( easy.mousepressed()){
    gameLevel = "Easy";
    sentence = loadSentences("easy");
    container.addBox(scrambleSentence(sentence));
    container.adjustBoxPosition();
  }else if ( medium.mousepressed()){
    gameLevel = "Medium";
    sentence = loadSentences("medium");
    container.addBox(scrambleSentence(sentence));
    container.adjustBoxPosition();
  }else if ( hard.mousepressed()){
    gameLevel = "Hard";
    sentence = loadSentences("hard");
    container.addBox(scrambleSentence(sentence));
    container.adjustBoxPosition();
  }
  easy.mouseReleasedFlag = false;
  medium.mouseReleasedFlag = false;
  hard.mouseReleasedFlag = false;
  background(#DF6589);
  noStroke();
  rectMode(CORNER);
  fill(#604170);
  rect(cX, cY1, cW, cH, 10);
  rect( cX, cY2, cW, cH, 10);
  container.draw();
  
  
  if ( undo.MouseReleased() && undo.hovered()){
      if ( container.unscrambledBoxes.size() > 0){
        container.scrambledBoxes.add(container.unscrambledBoxes.get(container.unscrambledBoxes.size()-1));
        container.words.append(container.unscrambledBoxes.get(container.unscrambledBoxes.size()-1).word);
        container.adjustBoxPosition();
        container.unscrambledBoxes.remove(container.unscrambledBoxes.size()-1);
      }
  }else if(clear.MouseReleased() && clear.hovered()){
    if ( container.unscrambledBoxes.size() > 0){
      int size = container.unscrambledBoxes.size();
      for ( int i= 1; i <= size; i++){
        container.scrambledBoxes.add(container.unscrambledBoxes.get(size-i));
        container.words.append(container.unscrambledBoxes.get(size-i).word);
      }
      container.scrambledBoxes.clear();
      container.addBox();
      container.adjustBoxPosition();
      container.unscrambledBoxes.clear();
    }
  }else if( check.MouseReleased() && check.hovered()){
    if ( container.unscrambledBoxes.size() == container.sentenceLength){
      String Sentence = container.getUnscrambledSentence();
      float i = levenshteinDistance(sentence, Sentence);
      score = int(getScore(i, Sentence.length()));
      totalScore +=score;
      message = new popUpMessage(score, 50, "score", 3, 474, 101); 
      scoreSound.rewind();
      scoreSound.play();
      delay(150);
      sentence = loadSentences(gameLevel);
      container.boxPositions.clear();
      container.scrambledBoxes.clear();
      container.unscrambledBoxes.clear();
      
      container.addBox(scrambleSentence(sentence));
      container.adjustBoxPosition();
    }else{
      message = new popUpMessage("Select all the words before checking!", "error", 5, 365, 96);
      errorSound.rewind();
      errorSound.play();
    }
    
  } 
  
  undo.draw();
  clear.draw();
  check.draw();
  exit.draw();
  message.draw();
  
  textSize(20);
  textAlign(LEFT, TOP);
  fill(255);
  text("Score: ", 72, 7);
  text(totalScore, 132, 7);
  text("Type: " + gameLevel,72, 40);
}
float getScore(float levenshteinDistance, int sentenceLength){
  return (1 - ((float) levenshteinDistance/sentenceLength))*50;
}
int levenshteinDistance(String s1, String s2) {
  int len1 = s1.length();
  int len2 = s2.length();
  
  int[][] dp = new int[len1 + 1][len2 + 1];

  for (int i = 0; i <= len1; i++) {
    for (int j = 0; j <= len2; j++) {
      if (i == 0) {
        dp[i][j] = j; 
      } else if (j == 0) {
        dp[i][j] = i;
      } else {
        int a = (s1.charAt(i - 1) == s2.charAt(j - 1)) ? 0 : 1;
        dp[i][j] = min(dp[i - 1][j] + 1, dp[i][j - 1] + 1, dp[i - 1][j - 1] + a); 
      }
    }
  }
  return dp[len1][len2];
}

StringList scrambleSentence( String sentence){
  String[] words = split(sentence, " ");
  StringList scrambledSentence = new StringList();
  for( String word: words){
    scrambledSentence.append(word);
  }
  scrambledSentence.shuffle();
  return scrambledSentence;
}

String loadSentences(String gameLevel){
  String sentence;
  int randomIndex;
  if ( gameLevel.toLowerCase().equals("easy")){
    for ( int i=0; i < 2 ; i++){
      randomIndex = int(random(easySentences.size()));
      if( !pickedSentences.get("easy").contains(randomIndex)){
        sentence = easySentences.get(randomIndex);
        pickedSentences.get("easy").add(randomIndex);
        return sentence;
      }else{
        i--;
      }
    }
  }else if ( gameLevel.toLowerCase().equals("medium")){
    for ( int i=0; i < 2 ; i++){
      randomIndex = int(random(mediumSentences.size()));
      if( !pickedSentences.get("medium").contains(randomIndex)){
        sentence = mediumSentences.get(randomIndex);
        pickedSentences.get("medium").add(randomIndex);
        return sentence;
      }else{
        i--;
      }
    }
  }else if (gameLevel.toLowerCase().equals("hard")){
    for ( int i=0; i < 2 ; i++){
      randomIndex = int(random(hardSentences.size()));
      if( !pickedSentences.get("hard").contains(randomIndex)){
        sentence = hardSentences.get(randomIndex);
        pickedSentences.get("hard").add(randomIndex);
        return sentence;
      }else{
        i--;
      }
    }
  }
  return "";
}
