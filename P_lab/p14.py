from itertools import permutations

distances = [
    [0, 40, 45, 15],
    [40, 0, 25, 15],
    [45, 25, 0, 25],
    [15, 25, 25, 0]
]

start = 0

def travelling_salesman(distances, start):
    num_cities = len(distances)
    min_cost = float('inf')
    best_routes = []

    for path in permutations(range(num_cities)):
        if path[0] == start:
            cost = 0
            for i in range(len(path) - 1):
                cost += distances[path[i]][path[i + 1]]
            cost += distances[path[-1]][start]  

            if cost < min_cost:
                min_cost = cost
                best_routes = [path]
            elif cost == min_cost:
                best_routes.append(path)

    return min_cost, best_routes


min_cost, routes = travelling_salesman(distances, start)

print("Minimum Cost:", min_cost)
print("Best Routes:")
for route in routes:
    print([*route, start])
