def bfs(graph, start):
    queue = [start]
    visited = []

    while queue:
        node = queue.pop(0)
        if node not in visited:
            visited.append(node)
            print(node, end=" ")

            for neighbor in graph[node]:
                if neighbor not in visited:
                    queue.append(neighbor)


graph = {
    'A': ['B', 'C'],
    'B': ['A', 'D'],
    'C': ['D', 'A'],
    'D': ['B', 'C']
}

bfs(graph, 'D')
