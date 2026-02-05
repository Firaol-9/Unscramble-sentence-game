class boxContainers{
  float startX; // the intial x position of the scrambledBoxes
  float startY; // the intial y position of the scrambledBoxes
  float startX1 = 206;
  float startY1 = 198;
  float w, h;
  float gapX = 5;
  float gapY = 5;
  float pBoxWidth;
  StringList words;
  float padding = 10;
  boolean mouseReleasedFlag;
  int sentenceLength;
  
  ArrayList<PVector> boxPositions;
  
  ArrayList<createBox> scrambledBoxes;
  ArrayList<createBox> removedBoxes = new ArrayList<createBox>(0); 
  ArrayList<createBox> unscrambledBoxes = new ArrayList<createBox>(0);
  AudioPlayer boxSound;
  boxContainers( float startX, float startY, AudioPlayer boxSound){
    this.startX = startX;
    this.startY = startY;
    this.boxSound = boxSound;
    
    scrambledBoxes = new ArrayList<createBox>(); 
    boxPositions = new ArrayList<PVector>(0);
  }
  
  void addBox( StringList words){ 
    this.words = words;
    sentenceLength = words.size();
    for( String word: words){
      createBox box = new createBox(word, boxSound);
      scrambledBoxes.add( box);
    }
  }
  void addBox(){ 
    for( String word: words){
      createBox box = new createBox(word, boxSound);
      scrambledBoxes.add( box);
    }
  }
  
  void draw(){
    for( int i= 0; i< boxPositions.size(); i++){
      scrambledBoxes.get(i).draw( boxPositions.get(i).x, boxPositions.get(i).y);
    }
    correctedBoxes();
    addActiveBoxes();
    mouseReleasedFlag = false;
  }
   
  void adjustBoxPosition(){
    float xPos = startX;
    float yPos = startY;
    boxPositions.clear();
    for( int i = 0; i< scrambledBoxes.size(); i++){
      if ( xPos + words.get(i).length()*scrambledBoxes.get(i).boxWidthFactor <= cX + cW - padding){ // checks if a box is in the region of the background rectangle
        PVector newVector = new PVector ( xPos, yPos);
        boxPositions.add(newVector);
        scrambledBoxes.get(i).draw();
        pBoxWidth = scrambledBoxes.get(i).w; // previous box's width;
        xPos = xPos + pBoxWidth + gapX;
      }else{ 
        xPos = startX;
        yPos = startY + scrambledBoxes.get(i).h + gapY;
        i--; // if the above 'if' condition becomes false, it won't draw the i index box. so it decreases the i value by 1 to draw the i box
      }
    }
  }
  
  void addActiveBoxes(){
    for ( int i = scrambledBoxes.size()-1; i >=0; i--){
      createBox box = scrambledBoxes.get(i);
      if ( MouseReleased() && box.hovered()){
        createBox box1 = new createBox(box.word, boxSound);
        PVector boxPosition = new PVector ( box.x, box.y);
        if ( unscrambledBoxes.size()==0){
          unscrambledBoxes.add( box1);
        } else{
          unscrambledBoxes.add(box1);
        }
        scrambledBoxes.remove(box);
        boxPositions.remove(boxPosition);
        words.removeValue(box.word);
        scrambledBoxes.clear();
        addBox();
        adjustBoxPosition();
      }
    }
  }
  void correctedBoxes(){
    if ( unscrambledBoxes.size() != 0){
      float xPos = startX1;
      float yPos = startY1;
      for( int i = 0; i < unscrambledBoxes.size(); i++){
        if ( xPos + unscrambledBoxes.get(i).word.length()*unscrambledBoxes.get(i).boxWidthFactor <= cX + cW - 10){
          unscrambledBoxes.get(i).draw(xPos, yPos);
          pBoxWidth = unscrambledBoxes.get(i).w; // previous box's width;
          xPos = xPos + pBoxWidth + gapX;
        } else{
          xPos = startX1;
          yPos = yPos + unscrambledBoxes.get(i).h + gapY;
          i--;
        }
      }
    }
  }
  void mouseReleased(){
    mouseReleasedFlag = true;
  }
  void mousePressed(){
    for ( createBox box: scrambledBoxes){
      box.mousePressed();
    }
    
  }
  boolean MouseReleased(){
    return mouseReleasedFlag;
  }
  boolean isAllScrambledBoxesAdded(){
    if ( unscrambledBoxes.size() == sentenceLength){
      return true;
    }else{
      return false;
    }
  }
  String getUnscrambledSentence(){
    String sentence="";
    if ( isAllScrambledBoxesAdded()){
      for( int i = 0; i < unscrambledBoxes.size(); i++){
        sentence += unscrambledBoxes.get(i).word;
        if ( i != unscrambledBoxes.size()-1){
          sentence += " ";
        }
      }
    }
    return sentence;
  }
}
