import heapq
def kruskal(n, edges):
    heapq.heapify(edges)
    mst, total_weight = [], 0
    connected = [False] * n
    while edges and len(mst) < n:
        weight, u, v = heapq.heappop(edges)
        if not (connected[u] and connected[v]):
            connected[u] = connected[v] = True
            mst.append((u, v, weight))
            total_weight += weight
    return mst, total_weight
edges = [(2, 0, 1), (1, 0, 2), (4, 2, 3), (3, 1, 3)]
print(kruskal(4, edges))