
class Player {
  PVector pos;
  PVector vel;
  PVector acc;

  // keeps track of direction to throw in that direnction
  PVector dir;

  // holding trash
  Trash heldTrash = null;

  // constructor
  Player(float startX, float startY) {
    pos = new PVector(startX, startY);
    vel = new PVector(0, 0);
    acc = new PVector(0, 0);
    dir = new PVector(0, 1);
  }


  void update() {
    // constantly reset acceleration
    acc.set(0, 0);

    // movement
    if (upKey == true) {
      acc.y = -0.6;
    }
    if (downKey == true) {
      acc.y = 0.6;
    }
    if (leftKey == true) {
      acc.x = -0.6;
    }
    if (rightKey == true) {
      acc.x = 0.6;
    }

    // Save facing direction whenever the player moves
    if (acc.mag() > 0) {
      dir = acc.copy();
      dir.normalize();
    }

    // Apply acceleration to velocity, and velocity to position
    vel.add(acc);
    vel.limit(4.5);
    pos.add(vel);

    // speed decay
    vel.mult(0.85);

    // Keep the player inside the circular platform
    float d = dist(pos.x, pos.y, centerX, centerY);
    if (d > platformSize - 15) {
      PVector fromCenter = new PVector(pos.x - centerX, pos.y - centerY);
      fromCenter.normalize();
      fromCenter.mult(platformSize - 15);
      pos.x = centerX + fromCenter.x;
      pos.y = centerY + fromCenter.y;
    }

    // holds trash in front of player
    if (heldTrash != null) {
      heldTrash.pos.x = pos.x + dir.x * 26;
      heldTrash.pos.y = pos.y + dir.y * 26;
    }
  }

  // picks up and throws trash
  void grabOrThrow() {
    if (heldTrash != null) {
      
      //throw trash in the direction the player is facing
      heldTrash.state = 3;
      heldTrash.vel = dir.copy();
      heldTrash.vel.mult(8);
      heldTrash = null;
    } else {
      // look for trash close enough to pick up
      for (int i = 0; i < trashList.size(); i++) {
        Trash t = trashList.get(i);
        if (t.state == 1 && dist(pos.x, pos.y, t.pos.x, t.pos.y) < 45) {
          heldTrash = t;
          t.state = 2;
          break;
        }
      }
    }
  }

  void display() {
    fill(255);
    stroke(0);
    ellipse(pos.x, pos.y, 30, 30);
  }
}
