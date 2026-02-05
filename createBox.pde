class createBox{
  float x, y, w;
  float h = 50;
  String word;
  float boxWidthFactor = 13;
  boolean active= false;
  AudioPlayer boxSound;
  
  color unhoveredFill = #ffffff, hoveredFill= #EEE4E4 , pressedFill= #ffffff;
  
  createBox( String word, float x , float y, AudioPlayer boxSound){
    this.word = word;
    this.x = x;
    this.y = y;
    this.boxSound = boxSound;
  }
  createBox( String word, AudioPlayer boxSound){
    this.word = word;
    this.boxSound =  boxSound;
  }
  void draw(float x, float y){
    this.x = x;
    this.y = y;
    draw();
  }
  void draw(){
    rectMode(CORNER);
    if( hovered() && mousePressed){
       fill(pressedFill); 
       
    } else if ( hovered()){
      fill(hoveredFill);
    }
    else{
      fill(unhoveredFill);
    }
    w = word.length()*boxWidthFactor;
    rect( x , y , w , h, 5);
    
    fill(255);
    fill(0);
    textAlign(CENTER, CENTER);
    textSize(18);
    text(word,x + w/2, y + h/2- textDescent()/2); 
  }
  void mousePressed(){
    if (hovered()){
      boxSound.rewind();
      boxSound.play();
    }
  }
  boolean hovered(){
    return mouseX > x  && mouseX <= x + w && mouseY > y && mouseY < y + h ;
  }
  
}
