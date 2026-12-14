// Walk on the circular platform, pick up falling trash squares, and throw them off before 4 pieces pile up on the platform.

// game setup
float centerX = 250;
float centerY = 265;
float platformSize = 180;


Player player;
ArrayList<Trash> trashList;
boolean gameOver = false;

// keyboard movement
boolean upKey = false;
boolean downKey = false;
boolean leftKey = false;
boolean rightKey = false;
boolean spaceBar = false;

// frame counter to spawn trash every 90 frames
int spawnTimer = 0;

void setup() {
  size(500, 500);
  resetGame();
}

void draw() {
  background(50);

  // draw the platform
  fill(180);
  stroke(0);
  ellipse(centerX, centerY, platformSize * 2, platformSize * 2);

  // check if game has ended
  if (gameOver == false) {
    player.update();

    //spawn a new piece of trash
    spawnTimer = spawnTimer + 1;
    if (spawnTimer >= 90) {
      trashList.add(new Trash());
      spawnTimer = 0;
    }

    // update all trash 
    for (int i = trashList.size() - 1; i >= 0; i--) {
      Trash t = trashList.get(i);
      t.update();

      // delete trash once it has been thrown off the screen
      if (t.pos.x < -30 || t.pos.x > width + 30 || t.pos.y < -30 || t.pos.y > height + 30) {
        trashList.remove(i);
      }
    }
  }

  // count how many pieces of trash are sitting on the platform (state == 1)
  int trashCount = 0;
  for (int i = 0; i < trashList.size(); i++) {
    Trash t = trashList.get(i);
    if (t.state == 1) {
      trashCount = trashCount + 1;
    }
  }

  // If 4 pieces are on the platform end the game
  if (trashCount >= 4) {
    gameOver = true;
  }

  //  the 4 indicator circles at the top 
  for (int i = 0; i < 4; i++) {
    stroke(0);
    if (i < trashCount) {
      fill(220, 0, 0);
    } else {
      fill(110);
    }
    ellipse(190 + i * 40, 35, 22, 22);
  }

  // draw the player and all trash
  player.display();
  for (int i = 0; i < trashList.size(); i++) {
    Trash t = trashList.get(i);
    t.display();
  }

  // show the game over screen when frozen
  if (gameOver == true) {
    fill(0, 150);
    noStroke();
    rect(0, 0, width, height);
    fill(255);
    textAlign(CENTER, CENTER);
    textSize(40);
    text("GAME OVER", 250, 230);
    textSize(20);
    text("Press R to Restart", 250, 275);
  }
}

void resetGame() {
  player = new Player(centerX, centerY);
  trashList = new ArrayList<Trash>();
  trashList.add(new Trash()); 
  spawnTimer = 0;
  gameOver = false;
}

void keyPressed() {
  //press r during game over to restart
  if (gameOver == true && (key == 'r' || key == 'R')) {
    resetGame();
  }

  // WASD movement
  if (key == 'w' || key == 'W') {
    upKey = true;
  }
  if (key == 's' || key == 'S') {
    downKey = true;
  }
  if (key == 'a' || key == 'A') {
    leftKey = true;
  }
  if (key == 'd' || key == 'D') {
    rightKey = true;
  }

  // spacebar to pick up and throw trash
  if (key == ' ' && spaceBar == false && gameOver == false) {
    spaceBar = true;
    player.grabOrThrow();
  }
}

void keyReleased() {
  if (key == 'w' || key == 'W') {
    upKey = false;
  }
  if (key == 's' || key == 'S') {
    downKey = false;
  }
  if (key == 'a' || key == 'A') {
    leftKey = false;
  }
  if (key == 'd' || key == 'D') {
    rightKey = false;
  }
  if (key == ' ') {
    spaceBar = false;
  }
}
