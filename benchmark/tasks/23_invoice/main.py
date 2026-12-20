import json

with open("invoice.json") as file:
    invoice = json.load(file)

print("Invoice for", invoice["customer"])
subtotal = 0
for line in invoice["lines"]:
    cost = line["quantity"] * line["price"]
    subtotal += cost
    print(f"{line['quantity']} x {line['item']}: {cost:.2f}")
tax = subtotal * invoice["tax"]
print(f"Subtotal: {subtotal:.2f}")
print(f"Tax: {tax:.2f}")
print(f"Total: {subtotal + tax:.2f}")
