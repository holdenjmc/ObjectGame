// Walk on the circular platform, pick up falling trash squares, and throw them off.

// game setup
float centerX = 250;
float centerY = 265;
float platformSize = 180;


Player player;
ArrayList<Trash> trashList;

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
  player = new Player(centerX, centerY);
  trashList = new ArrayList<Trash>();
  trashList.add(new Trash());
}

void draw() {
  background(50);

  // draw the platform
  fill(180);
  stroke(0);
  ellipse(centerX, centerY, platformSize * 2, platformSize * 2);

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

  // draw the player and all trash
  player.display();
  for (int i = 0; i < trashList.size(); i++) {
    Trash t = trashList.get(i);
    t.display();
  }
}

void keyPressed() {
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
  if (key == ' ' && spaceBar == false) {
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
