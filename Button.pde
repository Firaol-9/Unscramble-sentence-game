class Button {
  int pink = 0xffF05756, lightPink = 0xffF56F6E;
  int darkBlue = 0xff1F2029;
  color unhoveredFill = #ffffff, hoveredFill= #EEE4E4 , pressedFill= #ffffff;
  float x = 186, y = 105;
  float w = 78, h = 50, r = 11;

  boolean active = false;
  boolean mouseReleasedFlag= false;
  String label = "Button";
  boolean mousepressed= false;
  color fontColor = #000000;
  
  AudioPlayer buttonClickSound;

  Button (String label, float x, float y, AudioPlayer buttonSound) {
    this.label = label;
    this.x = x;
    this.y = y;
    this.buttonClickSound = buttonSound;
  }
  Button (String label, float x, float y, float w, float h, AudioPlayer buttonSound){
    this.label = label;
    this.x= x;
    this.y = y;
    this.w = w;
    this.h = h;
    this.buttonClickSound = buttonSound;
  }
  Button (String label, float x, float y, float w, float h, color Color, AudioPlayer buttonSound){
    this.label = label;
    this.x= x;
    this.y = y;
    this.w = w;
    this.h = h;
    this.unhoveredFill= Color;
    this.fontColor = #ffffff;
    this.buttonClickSound = buttonSound;
  }

  void draw () {
    if (hovered()) {
      if (mousePressed == true) {
        fill(unhoveredFill, 230);
      } else {
        fill (unhoveredFill, 230);
      }
    } else {
      if (active) {
        fill (unhoveredFill, 255 * 0.25);
      } else {
        fill (unhoveredFill);
      }
    }

    if (active) {
      strokeWeight (2);
    } else {
      strokeWeight (1);
    }
    noStroke();
    rect (x, y, w, h, r);

    fill (fontColor);
    textSize( 16);
    textAlign (CENTER, CENTER);
    text (label, x + w/2, y + h/2 - textDescent ()/2);
    
    mouseReleasedFlag= false;
  }
  void mouseReleased(){
    mouseReleasedFlag = true;
  }
  void mousePressed(){
    if (hovered()){
      buttonClickSound.rewind();
      buttonClickSound.play();
    }
  }
  
  boolean MouseReleased(){
    return mouseReleasedFlag;
  }
  public boolean hovered () {
    return mouseX > x && mouseX < x + w && mouseY > y && mouseY < y + h;
  }

  public boolean mousepressed() {
    if (hovered () && MouseReleased()) {
      mousepressed= true;
    } else {
      mousepressed=false;
    }
    return mousepressed;
  }
}
