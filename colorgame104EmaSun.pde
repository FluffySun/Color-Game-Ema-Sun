//Ema Sun
//1-4
//Color Game

import ddf.minim.*;
import ddf.minim.analysis.*;
import ddf.minim.effects.*;
import ddf.minim.signals.*;
import ddf.minim.spi.*;
import ddf.minim.ugens.*;

Minim minim;
AudioPlayer song;
AudioPlayer scc;
AudioPlayer fail;

//MODE VARIABLES
int mode = 0;

final int INTRO = 0;
final int GAME = 1;
final int GAMEOVER = 2;

//randomize
int randomWord;
int randomColor;

//color setup array
color[] colors = {#FF0000, #00FF00, #0000FF, #FFFF00, #FF00FF, #00FFFF};
String[] colorNames = {"RED", "GREEN", "BLUE", "YELLOW", "PURPLE", "CYAN"};

//randomize text showing
String currentWord="!READY!";
color currentColor =#000000;
boolean isMatching = false;

//scores
int score = 0;
int bestScore = 0;

//timer
float time;
float wait;
float showTimerText;

//GIF
PImage[] gif;
int numberOfFrames = 8;
int numberOfPages;
int f;

void setup() {
  size(1200, 1200, P2D);
  textAlign(CENTER, CENTER);
  rectMode(CENTER);
  
  //reset scores every single time THIS system opens
  score=0;
  bestScore=0;
  saveBestScore();

  //Sound
  minim=new Minim(this);
  song =minim.loadFile ("MUSIC (1).mp3");
  scc = minim.loadFile ("SUCCESS.wav");
  fail = minim.loadFile("FAILURE.wav");
  song.play();
  if (song !=null) {
    song.loop();
  }
  
  //random
  randomWord=(int)random(colorNames.length);
  randomColor=(int)random(colors.length);

  //load GIF
  gif = new PImage [numberOfFrames];
  int i = 0;
  numberOfFrames = 8;

  while (i < numberOfFrames) {
    gif [i] = loadImage ("frame_"+i+"_delay-0.06s.gif"); //multiple copies
    i=i+1;
  }
  
  //timer countdown+show
  time = millis();
  wait = 150;
  showTimerText = 50;
  
  //load/save best score
  loadBestScore();
}

void draw() {
  if (mode == INTRO) {
    showIntro();
  } else if (mode == GAME) {
    showGame();
  } else if (mode == GAMEOVER) {
    GAMEOVER();
 }
}

void startGame() {
  score = 0;
  mode = 0;
  mode = GAME;
}

void goGameOver() {
  if (score>bestScore) {
    println("Bestrecord: Score: " + score + " Best: " + bestScore);
    bestScore=score;
    saveBestScore();
  }
  mode=GAMEOVER;
  println("Score: "+score+" Best: "+bestScore);
}

void mouseReleased() {
  if (mode == INTRO) {
    introClicks();
  } else if (mode == GAMEOVER) {
    GameOverClicks();
  }
}

void saveBestScore() {
  String[]data={str(bestScore)};
  saveStrings("bestscore.txt",data);
  println("Saved best score: "+bestScore);
}

void loadBestScore() {
  String[]data=loadStrings("bestscore.txt");
  if (data!=null && data.length>0) {
    bestScore=int(data[0]);
    println("Loaded best score: "+bestScore);
  } else {
    println("No best score found.");
  }
}
