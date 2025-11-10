from itertools import combinations

def knapsack_brute_force(weights, values, capacity):
    n = len(weights)
    max_value = 0

    for i in range(1, n + 1):
        for subset in combinations(range(n), i):
            total_weight = sum(weights[j] for j in subset)
            total_value = sum(values[j] for j in subset)

            if total_weight <= capacity:
                max_value = max(max_value, total_value)

    return max_value


weights = [2, 2, 6, 4]
values = [6, 3, 5, 4]
capacity = 4

max_value = knapsack_brute_force(weights, values, capacity)
print("Maximum value using Brute Force:", max_value)
