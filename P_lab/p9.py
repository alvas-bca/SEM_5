n = int(input("Enter the value of n: "))
board = [[0] * n for _ in range(n)]

def is_safe(row, col):

    for i in range(row):
        if board[i][col] == 1:
            return False

    i, j = row - 1, col - 1
    while i >= 0 and j >= 0:
        if board[i][j] == 1:
            return False
        i -= 1
        j -= 1

    i, j = row - 1, col + 1
    while i >= 0 and j < n:
        if board[i][j] == 1:
            return False
        i -= 1
        j += 1

    return True


def place_queens(row):
    if row == n:
        return True

    for col in range(n):
        if is_safe(row, col):
            board[row][col] = 1
            if place_queens(row + 1):
                return True
            board[row][col] = 0

    return False


if place_queens(0):
    for r in board:
        print(r)
else:
    print("No solution exists")
