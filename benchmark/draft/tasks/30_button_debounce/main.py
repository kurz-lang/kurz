pressed = False
same = 0
for i, sample in enumerate("0010111101000011"):
    same = same + 1 if (sample == "1") != pressed else 0
    if same == 3:
        pressed = not pressed
        same = 0
        print(i, "pressed" if pressed else "released")
