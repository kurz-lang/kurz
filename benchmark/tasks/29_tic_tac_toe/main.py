LINES = [(0, 1, 2), (3, 4, 5), (6, 7, 8), (0, 3, 6), (1, 4, 7), (2, 5, 8), (0, 4, 8), (2, 4, 6)]


def status(board):
    for a, b, c in LINES:
        if board[a] != " " and board[a] == board[b] == board[c]:
            return f"{board[a]} wins"
    return "playing" if " " in board else "draw"


for board in "XXXOO    ", "XO XO  O ", "XOXXOOOXX", "X        ":
    print(status(board))
