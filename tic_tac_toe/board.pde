int[] board;
boolean isGameOver = false;

void keyPressed() {
  // Stop ESC from closing the window so it counts as an incorrect key
  if (key == ESC) {
    key = 0;
  }

  if (isGameOver) {
    println("The game has ended.");
  } else if (key < '0' || key > '8') {
    println("You did not press a number between 0-8.");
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
      println("Game still in progress.");
    }
  }
}

// The computer picks a random blank square
void playComputerTurn() {
  int square = int(random(CELL_COUNT));

  while (board[square] != EMPTY) {
    square = int(random(CELL_COUNT));
  }

  board[square] = COMPUTER;
  checkGameOver();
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
    endGame("The user won!");
  } else if (hasWon(COMPUTER)) {
    endGame("The computer won!");
  } else if (isBoardFull()) {
    endGame("Neither you nor the computer has won.");
  }
}

void endGame(String message) {
  isGameOver = true;
  println(message);
}
