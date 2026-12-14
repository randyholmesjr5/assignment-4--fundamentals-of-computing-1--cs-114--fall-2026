int[] board = new int[CELL_COUNT];
boolean isGameOver = false;

void keyPressed() {

    if (key == ESC) {
        key = 0;
    }

    if (isGameOver) {
      println("The game has ended.");
    } else if (key < '0' || key > '8') {
      println("Incorrect key. Please press a key from 0 to 8.");
    } else if (board[key - '0'] != EMPTY) {
      println("That square is taken. Choose another one.");
    } else {
      playUserTurn(key - '0');
    }
}

void playUserTurn(int square) {
  board[square] = USER;
  checkGameOver();

  if (!isGameOver) {
    playComputerTurn();

    if (!isGameOver) {
      println("The game is still in play.");
    }
  }
}

// Win if possible, otherwise block the user, otherwise pick at random
void playComputerTurn() {
  int square = findWinningSquare(COMPUTER);

  if (square == NO_SQUARE) {
    square = findWinningSquare(USER);
  }

  if (square == NO_SQUARE) {
    square = findRandomSquare();
  }

  board[square] = COMPUTER;
  checkGameOver();
}

// Returns a square that would let this player win right now
int findWinningSquare(int player) {
  for (int square = 0; square < CELL_COUNT; square++) {
    if (board[square] == EMPTY) {
      board[square] = player;
      boolean isWinner = hasWon(player);
      board[square] = EMPTY;

      if (isWinner) {
        return square;
      }
    }
  }

  return NO_SQUARE;
}

int findRandomSquare() {
  int square = int(random(CELL_COUNT));

  while (board[square] != EMPTY) {
    square = int(random(CELL_COUNT));
  }

  return square;
}

boolean hasWon(int player) {
  for (int[] winningLine : WINNING_LINES) {
    if (board[winningLine[0]] == player
      && board[winningLine[1]] == player
      && board[winningLine[2]] == player) {
      return true;
    }
  }

  return false;
}

boolean isBoardFull() {
  for (int mark : board) {
    if (mark == EMPTY) {
      return false;
    }
  }

  return true;
}

void checkGameOver() {
  if (hasWon(USER)) {
    endGame("You won!");
  } else if (hasWon(COMPUTER)) {
    endGame("The computer won!");
  } else if (isBoardFull()) {
    endGame("No one has won.");
  }
}

void endGame(String message) {
  isGameOver = true;
  println(message);
}
