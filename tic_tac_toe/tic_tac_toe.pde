void setup() {
  size(500, 500);
  board = new int[CELL_COUNT];
  println("Press a key from 0 to 8 to choose a square.");
  playComputerTurn();
}

void draw() {
  background(BACKGROUND_COLOR);
  drawBoard();
  drawMarks();
}
