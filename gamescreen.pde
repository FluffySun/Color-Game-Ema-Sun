//// COLOR PALETTE
color black = #000000;
color white = #ffffff;
color brown = #bc6c25;
color lbrown= #dda15e;
color cream = #fefae0;
color dgreen = #119da4;
color blue = #19647e;
color red = #cc2936;
color pink = #ebbab9;
color green = #38726c;
color tiffanygreen = #84dccf;
color beige = #f5f5dc;

void showGame() {
  background(255);
  rectMode(CORNER);
  //text
  textFont(createFont("OctoberCompressedTL-Black", 24));

  noStroke();
  fill(black);
  rect(0, 0, width/2, height);
  
  fill(white);
  rect(width/2, 0, width/2, height);

  //Match
  textAlign(CENTER, CENTER);
  fill(white);
  textSize(80);
  text("Match",width/2-400, height/2+100);

  //Don't Match
  fill(black);
  textSize(80);
  text("Don't Match", width/2 + 400, height/2 + 100);
  
  //timer show text
  fill(tiffanygreen);
  textSize(40);
  textAlign(CENTER, CENTER);
  text("Time: "+wait,width/2, 100);
  
  //timer align with text
  float growingSize = map(wait,150, 0,80,200);
  textSize(growingSize);
  
  fill(colors[randomColor]);
  text(colorNames[randomWord], width/2, height/2);
  
  if (growingSize>= 200) {
  mode =GAMEOVER;
  }

  wait--;

  if (wait <= 0) {
    goGameOver();
    mode= GAMEOVER;
  }
}

void keyPressed() {
  if (mode==GAME) {
    if (keyCode==LEFT) {
     // Match
      if (randomColor==randomWord) {
        score++;
        scc=minim.loadFile("SUCCESS.wav");
        scc.play();
        wait=150;
        random1();
      }else{ 
       fail=minim.loadFile("FAILURE.wav");
       fail.play();
       goGameOver();
      }
    } else if (keyCode==RIGHT) {
      //Don't Match
      if (randomColor!=randomWord) {
        score++;
        scc=minim.loadFile("SUCCESS.wav");
        scc.play();
        wait=150;
        random1();
      }else{
        fail = minim.loadFile("FAILURE.wav");
        fail.play();
        goGameOver();
      }
    }
  }
}

void random1() {
  randomWord = (int) random(colorNames.length);
  if (random(1) < 0.5) {
    randomColor = randomWord;
  } else {
    randomColor = (int) random(colors.length);
    while (randomColor == randomWord) {
      randomColor = (int) random(colors.length);
    }
  }
}
