void showIntro() {
  background(0);
  rectMode(CENTER);
  
  //text
  textFont(createFont("ArimaMadurai-SemiBold", 45));
  
  image(gif[f], 0, 0, width, height);
  
  if (frameCount % 2==0) {
    f=f + 1;
    if (f==numberOfFrames) {
      f=0;
    }
  }

  textAlign(CENTER, CENTER);
  fill(red);
  text("Color Game",width/2, height/2);

  float buttonX =width/2;
  float buttonY =height/2+100;
  float buttonW =200;
  float buttonH =60;

  boolean hovering = mouseX>buttonX -buttonW/2 && mouseX < buttonX + buttonW/2 &&mouseY>buttonY -buttonH/ 2 && mouseY< buttonY+ buttonH/2;
  
  if (hovering) {
    fill(lbrown);
  } else {
    fill(pink);
  }

  stroke(tiffanygreen);
  rect(buttonX, buttonY,buttonW,buttonH);

  fill(red);
  textSize(30);
  text("I'M READY!",buttonX, buttonY);
}

void introClicks() {
  float startButtonX=width/2;
  float startButtonY=height/2+100;
  float startButtonW=200;
  float startButtonH=60;
  if (mode==INTRO) {
    if (mouseX > startButtonX-startButtonW/2 && mouseX<startButtonX + startButtonW/2 && mouseY > startButtonY-startButtonH/2 && mouseY< startButtonY+startButtonH/2) {
      mode = GAME;
      score = 0;
    }
  }
}
