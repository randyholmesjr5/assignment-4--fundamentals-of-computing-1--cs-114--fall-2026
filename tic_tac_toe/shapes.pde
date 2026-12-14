void drawBoard() {
  stroke(LINE_COLOR);
  strokeWeight(LINE_WEIGHT);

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
