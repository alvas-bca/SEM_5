import heapq

def prims_algorithm(graph, start):
    mst = []                
    visited = set()         
    min_heap = [(0, start)] 

    while min_heap:
        weight, vertex = heapq.heappop(min_heap)

        if vertex in visited:
            continue

        visited.add(vertex)
        mst.append((vertex, weight))

        for neighbor, edge_weight in graph[vertex]:
            if neighbor not in visited:
                heapq.heappush(min_heap, (edge_weight, neighbor))

    return mst


# Example Graph
graph = {
    'A': [('B', 2), ('C', 1)],
    'B': [('A', 2), ('D', 3)],
    'C': [('A', 1), ('D', 4)],
    'D': [('B', 3), ('C', 4)]
}

print("Minimum Spanning Tree (Vertex, Weight):")
print(prims_algorithm(graph, 'A'))
