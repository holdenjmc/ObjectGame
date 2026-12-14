
class Trash {
  // vectors 
  PVector pos;
  PVector vel;
  PVector acc;

  // landing zone
  float targetX;
  float targetY;

  // States:                0 = falling           1 = on platform            2 = held           3 = thrown
  int state = 0;

  // constructor
  Trash() {
    // pick a random spot on the platform
    targetX = random(centerX - platformSize + 30, centerX + platformSize - 30);
    targetY = random(centerY - platformSize + 30, centerY + platformSize - 30);
    while (dist(targetX, targetY, centerX, centerY) > platformSize - 30) {
      targetX = random(centerX - platformSize + 30, centerX + platformSize - 30);
      targetY = random(centerY - platformSize + 30, centerY + platformSize - 30);
    }

    // start falling from above landing spot
    pos = new PVector(targetX, 0);
    vel = new PVector(0, 0);
    acc = new PVector(0, 0.2); 
  }

  void update() {
    if (state == 0) {
      
      // gravity
      vel.add(acc);
      pos.add(vel);
      if (pos.y >= targetY) {
        pos.y = targetY;
        vel.set(0, 0);
        acc.set(0, 0);
        state = 1; 
      }
    } else if (state == 3) {
      // throw trash
      vel.add(acc);
      pos.add(vel);
    }
  }
  void display() {
    // trash shadow
    if (state == 0) {
      fill(130);
      noStroke();
      ellipse(targetX, targetY, 20, 20);
    }

    // draw the trash
    fill(40);
    stroke(0);
    rect(pos.x - 15, pos.y - 15, 30, 30);
  }
}
