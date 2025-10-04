float buttonX = 600;
float buttonY = 400;

void GAMEOVER() {
  background(50, 0, 0);
  
  //text
  textFont(createFont("ArimaMadurai-SemiBold", 45));

  fill(255, 0, 0);
  textSize(64);
  textAlign(CENTER, CENTER);
  text("GAME OVER!", width/2, 150);
  
  text("Score: "+score, width/2, 250);
  text("Best Score: "+bestScore, width/2, 300);

  textSize(36);

  float d = dist(mouseX, mouseY, buttonX, buttonY);
  if (d < 50) {
    fill(blue);
  } else {
    fill(200);
  }

  ellipse(buttonX, buttonY, 100, 100);

  fill(0);
  textSize(50);
  text("->", buttonX, buttonY);
}

void GameOverClicks() {
  float d = dist(mouseX, mouseY, buttonX, buttonY);
  if (d < 50) { 
   mode = INTRO;
   score = 0;
   wait = 150;
   showTimerText = 30;
   randomWord = (int)random(colorNames.length);
   randomColor = (int)random(colors.length);
  }
}
