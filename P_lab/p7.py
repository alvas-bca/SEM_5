visited = []

def dfs(graph, node, visited):
    if node not in visited:
        print(node, end=" ")
        visited.append(node)
        for neighbor in graph[node]:
            dfs(graph, neighbor, visited)

graph = {
    'A': ['B', 'C'],
    'B': ['A', 'D'],
    'C': ['D', 'A'],
    'D': ['B', 'C']
}

dfs(graph, 'D', visited)
