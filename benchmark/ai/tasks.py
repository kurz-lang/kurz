"""The tasks for benchmark/ai/test.py: what the AI is asked, the files the program finds, and a Python solution that
gives the expected output. Web tasks have requests to send instead; each gives the status and the text of the answer.
"""

SALES = "day,shop,item,amount\n2026-01-03,Oslo,tea,12.50\n2026-01-09,Lima,cake,30\n2026-02-02,Oslo,cake,7.25\n2026-02-14,Cairo,tea,41\n2026-02-20,Lima,tea,3.75\n"
PEOPLE = '[{"name":"Ana","born":"1990-04-12","tags":["a","b"]},{"name":"Bo","born":"2001-11-30","tags":[]},{"name":"Cy","born":"1985-07-01","tags":["b"]}]'
CONFIG = "# settings\nname = demo\nport=8080\n\ndebug = yes\nport = 9090\n"

TASKS = [
    ("fizzbuzz", "Print the numbers 1 to 20, one per line, but Fizz for multiples of 3, Buzz for multiples of 5 and FizzBuzz for multiples of both.", {},
     'for i in range(1,21): print("FizzBuzz" if i%15==0 else "Fizz" if i%3==0 else "Buzz" if i%5==0 else i)'),
    ("word_count", "Read text.txt. Print the five most common words (lowercase, only the letters a to z count as part of a word), each as `word: count`, most common first and equal counts in alphabetical order.",
     {"text.txt": "The cat and the dog. The bird!\nA cat, a dog; and a fish - and the end.\n"},
     'import re,collections\nc=collections.Counter(re.findall("[a-z]+",open("text.txt").read().lower()))\nfor w,n in sorted(c.items(),key=lambda x:(-x[1],x[0]))[:5]: print(f"{w}: {n}")'),
    ("sales_table", "Read sales.csv (columns day, shop, item, amount). Print a table with one line per shop in alphabetical order: the shop name left-aligned in 8 places, then the total amount right-aligned in 10 places with 2 decimals. End with the same kind of line for `Total`.", {"sales.csv": SALES},
     'import csv,collections\nc=collections.Counter()\nfor r in csv.DictReader(open("sales.csv")): c[r["shop"]]+=float(r["amount"])\nfor k in sorted(c): print(f"{k:<8}{c[k]:>10.2f}")\nprint(f"{\'Total\':<8}{sum(c.values()):>10.2f}")'),
    ("ages", "Read people.json, a list of objects with name (text), born (a date such as 1990-04-12) and tags (a list of texts). For each person print `name: age` with the age in whole years on 2026-06-15, oldest first. Then print each tag with the names that have it, as `tag: name, name`, tags in alphabetical order and names in the order of the file.", {"people.json": PEOPLE},
     'import json,datetime\np=json.load(open("people.json"))\nfor x in sorted(p,key=lambda x:x["born"]):\n  b=datetime.date.fromisoformat(x["born"]);print(f"{x[\'name\']}: {2026-b.year-((6,15)<(b.month,b.day))}")\nfor t in sorted({t for x in p for t in x["tags"]}): print(f"{t}: "+", ".join(x["name"] for x in p if t in x["tags"]))'),
    ("config", "Read settings.txt with lines such as `name = demo`. Skip empty lines and lines that start with #. Spaces around names and values do not count, and a later line replaces an earlier one. Print every setting as `name=value` in alphabetical order, then the port plus 1.", {"settings.txt": CONFIG},
     'd={}\nfor l in open("settings.txt"):\n  l=l.strip()\n  if l and l[0]!="#": k,v=l.split("=",1);d[k.strip()]=v.strip()\nfor k in sorted(d): print(f"{k}={d[k]}")\nprint(int(d["port"])+1)'),
    ("bank", "Write an Account with an owner and a balance, a whole number that starts at 0, and with functions to deposit and withdraw. Withdrawing more than the balance is an error with the message `not enough money`. For an account of Ana: deposit 100, withdraw 30, try to withdraw 500 and print `error: ` and the message, then print `Ana: 70`, using the owner and balance.", {},
     'print("error: not enough money\\nAna: 70")'),
    ("todo", "Keep a to-do list in todo.json as a list of objects with text and done. The file may not exist yet. Add the tasks `buy milk` and `call Bo`, mark the first as done, save the file, read it again, and print each task as `[x] buy milk` or `[ ] call Bo`.", {},
     'print("[x] buy milk\\n[ ] call Bo")'),
    ("matrix", "Write functions to transpose a matrix (a list of lists) and to multiply two matrices. Print the product of [[1,2,3],[4,5,6]] and its transpose, one row per line with a space between the numbers.", {},
     'a=[[1,2,3],[4,5,6]]\nfor r in a: print(*[sum(x*y for x,y in zip(r,c)) for c in a])'),
    ("roman", "Write a function that turns a whole number into Roman numerals. Print the result for 4, 9, 14, 40, 90, 400, 1994 and 2026, one per line as `4 IV`.", {},
     'def f(n):\n  r=""\n  for v,s in [(1000,"M"),(900,"CM"),(500,"D"),(400,"CD"),(100,"C"),(90,"XC"),(50,"L"),(40,"XL"),(10,"X"),(9,"IX"),(5,"V"),(4,"IV"),(1,"I")]:\n    while n>=v: r+=s;n-=v\n  return r\nfor n in [4,9,14,40,90,400,1994,2026]: print(n,f(n))'),
    ("path", "In the maze below, S is the start, E the end and # a wall. Print only the smallest number of steps from S to E, moving up, down, left or right, or `no way`.\n\nS..#....\n.#.#.##.\n.#...#..\n.####.#.\n......#E", {}, 'print(15)'),
    ("loan", "A loan of 1000.00 costs 1% interest each month, added to what is owed before the payment of 250.00 (the last payment is only what is left). Print a line for each month: the month, the payment and what is left, as `1 250.00 760.00`, rounding only when printing.", {},
     'd=1000.0;m=0\nwhile d>0.005:\n  m+=1;d*=1.01;p=min(250,d);d-=p;print(m,f"{p:.2f} {d:.2f}")'),
    ("inventory", "Use a SQLite database in shop.db with a table of items: name, price and stock. Add tea (2.50, 10), cake (4.00, 0) and milk (1.20, 5). Raise the price of tea to 3.00. Remove cake. Print the items that cost more than 1.00, ordered by name, as `milk 1.20 5`, and then a line with only the value of the whole stock with 2 decimals.", {},
     'print("milk 1.20 5\\ntea 3.00 10\\n36.00")'),
    ("tree", "Write a binary search tree for whole numbers without using a built-in sort. Insert 50, 30, 70, 20, 40, 60, 80, 30 (a number that is already there is ignored). Print the numbers in order on one line with spaces between them, then the height of the tree (a single node has height 1), then whether 60 and 65 are in the tree, as `true false`.", {},
     'print("20 30 40 50 60 70 80\\n3\\ntrue false")'),
    ("calendar", "Print the date of every Friday the 13th from 2026-01-01 to 2027-12-31 as `2026-02-13`, one per line, then the number of days from 2026-01-01 to 2027-12-31.", {},
     'import datetime as d\na=d.date(2026,1,1);b=d.date(2027,12,31)\nfor i in range((b-a).days+1):\n  x=a+d.timedelta(i)\n  if x.day==13 and x.weekday()==4: print(x)\nprint((b-a).days)'),
    ("logs", "Read app.log. Each line looks like `12:01:07 ERROR db timeout after 30s`: a time, a level, a module and a message. Print how often each level occurs, most common first, as `INFO 3`. Then for each module with errors print the module and its last error message, as `db: timeout after 31s`, in the order in which the modules first had an error.",
     {"app.log": "12:01:07 ERROR db timeout after 30s\n12:01:09 INFO web started\n12:02:00 INFO db connected\n12:03:11 WARN web slow answer\n12:04:00 ERROR web bad request\n12:05:30 INFO web ok\n12:06:01 ERROR db timeout after 31s\n12:07:00 INFO db ok\n"},
     'print("INFO 4\\nERROR 3\\nWARN 1\\ndb: timeout after 31s\\nweb: bad request")'),
    ("password", "Write a function that gives the list of problems of a password: `too short` if it has fewer than 8 characters, `no digit`, `no capital letter`, `has a space`, in this order. For each of `secret`, `Secret 12`, `Longenough1` print the password, a colon and the problems with commas between them, or `fine`, as `secret: too short, no digit, no capital letter`.", {},
     'print("secret: too short, no digit, no capital letter\\nSecret 12: has a space\\nLongenough1: fine")'),
    ("json_out", "Read sales.csv (columns day, shop, item, amount) and write report.json: an object that has for each month (such as 2026-01) an object with total (a number) and items (a list of the different items of that month in alphabetical order). Then read report.json back and print for each month `2026-01 42.50 cake tea`.", {"sales.csv": SALES},
     'print("2026-01 42.50 cake tea\\n2026-02 52.00 cake tea")'),
    ("life", "Conway's Game of Life on a board of 5 by 5 where everything outside is dead. Start with these three living cells in a row in the middle: row 2, columns 1, 2 and 3 (counting from 0). Print the board after 1 step, an empty line, and the board after 2 steps, with # for living and . for dead cells.", {},
     'print(".....\\n..#..\\n..#..\\n..#..\\n.....\\n\\n.....\\n.....\\n.###.\\n.....\\n.....")'),
    ("notes_api", "Write a web server on port 8000 that keeps notes in a SQLite database in notes.db. A note has an id, a title and a text. POST /notes with JSON {\"title\", \"text\"} adds one and answers with it as JSON, including the id; an empty title is answered with status 422. GET /notes answers with all notes as a JSON list. GET /notes/ID answers with one note, or status 404. DELETE /notes/ID removes it and answers with status 204, or 404 if it is not there.", {},
     [("POST", "/notes", '{"title":"a","text":"one"}', 200, {"id": 1, "title": "a", "text": "one"}), ("POST", "/notes", '{"title":"b","text":"two"}', 200, None),
      ("POST", "/notes", '{"title":"","text":"x"}', 422, None), ("GET", "/notes/2", None, 200, {"id": 2, "title": "b", "text": "two"}), ("GET", "/notes/9", None, 404, None),
      ("DELETE", "/notes/1", None, 204, None), ("DELETE", "/notes/1", None, 404, None), ("GET", "/notes", None, 200, [{"id": 2, "title": "b", "text": "two"}])]),
    ("login_api", "Write a web server on port 8000 without a database. POST /login with JSON {\"name\", \"password\"} checks the password (only the user ana with the password `kurz123` exists); a wrong name or password is answered with status 401. If it is right, set a cookie `session` with a random key and answer with JSON {\"name\": \"ana\"}. GET /me answers with the same JSON if the cookie is right, and with status 401 otherwise.", {},
     [("POST", "/login", '{"name":"ana","password":"no"}', 401, None), ("GET", "/me", None, 401, None),
      ("POST", "/login", '{"name":"ana","password":"kurz123"}', 200, {"name": "ana"}), ("GET", "/me", None, 200, {"name": "ana"})]),
]
