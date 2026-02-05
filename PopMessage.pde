class popUpMessage{
  String messageType = "", message;
  int duration = 0, x, y, startTime, score, maxScore;
  PShape error = loadShape("shapes/cancel.svg");
  PFont defaultFont;
  
  popUpMessage(){
    
  }
  popUpMessage (String message,String messageType, int duration, int x, int y){//popup message for error message
    this.message = message;
    this.messageType = messageType;
    this.duration = duration * 1000;//convert second to milli second
    this.x = x;
    this.y = y;
    startTime = millis();
  }
  popUpMessage(int score, int maxScore,String messageType, int duration, int x, int y){//popup message for score
    this.score = score;
    this.maxScore = maxScore;
    this.messageType = messageType;
    this.duration = duration * 1000;
    this.x = x;
    this.y = y;
    startTime = millis();
  }
  void draw(){
    if ( millis() - startTime < duration){
      if ( messageType.toLowerCase().equals("error")){
        noStroke();
        rectMode( CORNER); 
        fill(#FD6262);
        rect(x, y, 264, 62, 7);
        fill(255);
        rect(x + 6, y, 258, 62);
        shape(error, x + 12, y +14, 34, 35);
        
        fill(#FD6262);
        textAlign(LEFT, TOP);
        textSize(20);
        text("Error", x+ 53, y+7);
        fill(#707070);
        textSize(12);
        text(message, x + 53, y + 34);
      } else if ( messageType.toLowerCase().equals("score")){
         fill(#51D180);
         textAlign( LEFT, TOP);
         textSize(20);
         text(score + "/"+ maxScore,x, y);
         
         textAlign(CENTER, TOP);
         text(getFeedback(score, maxScore), x +26, y+21);
         
      }
    }
  }

  String getFeedback( int score, int maxScore){
    String feedback= "";
    float x = score, y = maxScore;
    float ratio= x/y;
    if ( ratio == 1){
      feedback = "Perfect Score!";
    }else if( ratio > 0.8){
      feedback = "Unstoppable! you aced it!";
    }else if( ratio > 0.6){
      feedback = "Well played! keep it up!";
    }else if ( ratio > 0.4){
      feedback = "Good!";
    }else{
      feedback = "Not bad!";
    }
    return feedback;
  }
  
}
