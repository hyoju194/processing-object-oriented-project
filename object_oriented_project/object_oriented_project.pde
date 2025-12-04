ArrayList<Star> stars;
ArrayList<Meteor> meteors;

PVector rocketLocation;

int maxStars = 100;
int maxMeteors = 20;

String gameState;

void setup() {
  size(800, 400);
  gameState = "start";

  stars = new ArrayList<Star>();
  meteors = new ArrayList<Meteor>();

  rocketLocation = new PVector(width/2, height/2);

  textAlign(CENTER, CENTER);
}

void draw() {
  background(0);
  // Over (quit the all movement with return)
  if (gameState == "Over") {
    overGame();
    return;
  }
  // set the game start and play
  if (gameState == "start") {
    startGame();
  } else if (gameState == "play") {
    playGame();
  }
}


//  START screen
void startGame() {
  textAlign(CENTER, CENTER);
  textSize(25);
  fill(255);
  text("Click Anywhere to play!", width/2, height/2);

//press the mouse to start
  if (mousePressed == true) {
    gameState = "play";
  }
}

//  PLAY screen
void playGame() {
  background(10, 10, 30);

  // rocket follow the mouse
  rocketLocation.x = mouseX;
  rocketLocation.y = mouseY;

  noStroke();
  rectMode(CENTER);

  // body
  fill(200);
  rect(rocketLocation.x, rocketLocation.y, 20, 40);

  // head
  fill(255, 100, 100);
  triangle(rocketLocation.x - 10, rocketLocation.y - 20, rocketLocation.x + 10, rocketLocation.y - 20,rocketLocation.x,rocketLocation.y - 40);

  // fire
  fill(255, 180, 0);
  triangle(rocketLocation.x - 6, rocketLocation.y + 20, rocketLocation.x + 6, rocketLocation.y + 20,rocketLocation.x,rocketLocation.y + 35);

  // make the star
  if (frameCount % 10 == 0) {
    stars.add(new Star());
  }

  // limitation for 100 stars
  if (stars.size() > maxStars) {
    stars.remove(0);
  }

  // update the stars and draw it
  for (int i = 0; i < stars.size(); i++) {
    Star s = stars.get(i);
    s.update();
    s.display();
  }

  // make the meteor
  if (frameCount % 8 == 0) {
    meteors.add(new Meteor());
  }

  // limitation for 20 meteors
  if (meteors.size() > maxMeteors) {
    meteors.remove(0);
  }

  // update the meteor and draw it 
  for (int i = 0; i < meteors.size(); i++) {
    Meteor m = meteors.get(i);
    m.update();
    m.display();

  // collision detect
    float meteorX = m.location.x;
    float meteorY = m.location.y;

    float rocketX = rocketLocation.x;
    float rocketY = rocketLocation.y;

    float distance = dist(meteorX, meteorY, rocketX, rocketY);

    if (distance < 30) {
      gameState = "Over";
    }
  }
}

//  GAME OVER screen

void overGame() {
  fill(0, 0, 0);
  noStroke();
  rectMode(CORNER);
  rect(0, 0, width, height);

  fill(255);
  float btnX = width/2, btnY = height/2;
  float btnW = 220, btnH = 80;
  rect(btnX - btnW/2, btnY - btnH/2, btnW, btnH, 20);

  fill(0);
  textSize(20);
  text("GAME OVER, RESTART", width/2, height/2);

  //press the button to restart
  if (mousePressed && mouseX > btnX - btnW/2 && mouseX < btnX + btnW/2 && mouseY > btnY - btnH/2 && mouseY < btnY + btnH/2) {

  // reset the screen and go back to start page
    resetGame();
    gameState = "start";
  }
}

//  resetGame function
void resetGame() {
  stars.clear();
  meteors.clear();
}


//  STAR 
class Star {
  PVector location;
  PVector velocity;
  float size;

  Star() {
    location = new PVector(random(width), random(height));
    velocity = new PVector(random(-3, 3), random(-3, 3));
    size = random(3, 6);
  }

  void update() {
    location.add(velocity);

    if (location.x < 0 || location.x > width) { //wall-bumping effect
      velocity.x *= -1;
    }
    if (location.y < 0 || location.y > height) { //wall-bumping effect
      velocity.y *= -1;
    }
  }

  void display() {
    noStroke();
    fill(200, 200, 255);
    ellipse(location.x, location.y, size, size);
  }
}

//  METEOR 
class Meteor {
  PVector location;
  PVector velocity;
  PVector acceleration;
  float w, h;

  Meteor() {
    location = new PVector(random(width), 0);
    velocity = new PVector(0, random(1, 5));   // move to only Y axis
    acceleration = new PVector(0, 0.12);       // acclelration

    w = random(15, 35);
    h = random(20, 40);
  }

  void update() {
    velocity.add(acceleration);
    location.add(velocity);
  }

  void display() {
    noStroke();
    fill(150, 120, 80);
    rectMode(CENTER);
    rect(location.x, location.y, w, h);
  }
}
