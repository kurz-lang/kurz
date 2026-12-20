def build_order(needs):
    order = []
    visiting = set()

    def visit(name):
        if name in order:
            return
        if name in visiting:
            raise ValueError(f"cycle at {name}")
        visiting.add(name)
        for need in needs[name]:
            visit(need)
        order.append(name)

    for name in needs:
        visit(name)
    return order


for needs in {"app": ["db", "web"], "web": ["http"], "db": [], "http": []}, {"a": ["b"], "b": ["a"]}:
    try:
        print(*build_order(needs))
    except ValueError as error:
        print("error:", error)
