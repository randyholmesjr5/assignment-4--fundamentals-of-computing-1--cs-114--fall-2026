final int CANVAS_SIZE = 500;
final int GRID_SIZE = 3;
final int CELL_COUNT = GRID_SIZE * GRID_SIZE;
final int CELL_SIZE = CANVAS_SIZE / GRID_SIZE;

final int EMPTY = 0;
final int COMPUTER = 1;
final int USER = 2;
final int NO_SQUARE = -1;

final int MARK_PADDING = 35;
final int LINE_WEIGHT = 6;
final color BACKGROUND_COLOR = #FFFFFF;
final color LINE_COLOR = #000000;

// Every row, column, and diagonal that wins the game
final int[][] WINNING_LINES = {
  {0, 1, 2}, {3, 4, 5}, {6, 7, 8},
  {0, 3, 6}, {1, 4, 7}, {2, 5, 8},
  {0, 4, 8}, {2, 4, 6}
};
