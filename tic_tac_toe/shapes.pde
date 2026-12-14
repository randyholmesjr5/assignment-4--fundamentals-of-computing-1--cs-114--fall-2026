void drawBoard() {
  stroke(LINE_COLOR);

  for (int i = 1; i < GRID_SIZE; i++) {
    int offset = i * CELL_SIZE;
    line(offset, 0, offset, CANVAS_SIZE);
    line(0, offset, CANVAS_SIZE, offset);
  }
}

void drawMarks() {
  for (int square = 0; square < CELL_COUNT; square++) {
    int x = (square % GRID_SIZE) * CELL_SIZE;
    int y = (square / GRID_SIZE) * CELL_SIZE;

    if (board[square] == COMPUTER) {
      drawX(x, y);
    } else if (board[square] == USER) {
      drawO(x, y);
    }
  }
}

void drawX(int x, int y) {
  line(x, y, x + CELL_SIZE, y + CELL_SIZE);
  line(x + CELL_SIZE, y, x, y + CELL_SIZE);
}

void drawO(int x, int y) {
  fill(CIRCLE_COLOR);
  ellipse(x + CELL_SIZE / 2, y + CELL_SIZE / 2, CELL_SIZE, CELL_SIZE);
}
