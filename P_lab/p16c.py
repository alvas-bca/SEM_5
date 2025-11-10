import heapq

def find_parent(parent, node):
    if parent[node] != node:
        parent[node] = find_parent(parent, parent[node])
    return parent[node]

def union(parent, rank, u, v):
    root_u = find_parent(parent, u)
    root_v = find_parent(parent, v)

    if root_u != root_v:
        if rank[root_u] < rank[root_v]:
            parent[root_u] = root_v
        elif rank[root_u] > rank[root_v]:
            parent[root_v] = root_u
        else:
            parent[root_v] = root_u
            rank[root_u] += 1
        return True
    return False


def kruskal(n, edges):
    heapq.heapify(edges)
    parent = [i for i in range(n)]
    rank = [0] * n
    mst = []
    total_weight = 0

    while edges and len(mst) < n - 1:
        weight, u, v = heapq.heappop(edges)
        if union(parent, rank, u, v):
            mst.append((u, v, weight))
            total_weight += weight

    return mst, total_weight


# Example usage
edges = [
    (2, 0, 1),
    (1, 0, 2),
    (4, 2, 3),
    (3, 1, 3)
]

mst, total_weight = kruskal(4, edges)

print("Edges in MST:", mst)
print("Total Weight:", total_weight)
