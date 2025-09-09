//adjacency list method

class Graph {
  Map<int, List<int>> graph = {};

  void insert(int startVertex, int endVertex, [bool isBiDirectional = false]) {
    if (!graph.containsKey(startVertex)) {
      graph[startVertex] = [];
    }
    if (!graph.containsKey(endVertex)) {
      graph[endVertex] = [];
    }
    graph[startVertex]?.add(endVertex);
    if (isBiDirectional) {
      graph[endVertex]?.add(startVertex);
    }
  }

  List<int> bfs(int vertex) {
    List<int> queue = [];
    Set<int> visited = {};

    visited.add(vertex);
    queue.add(vertex);

    while (queue.isNotEmpty) {
      int current = queue.removeAt(0);
      for (var i in graph[current]!) {
        if (!visited.contains(i)) {
          visited.add(i);
          queue.add(i);
        }
      }
    }
    return visited.toList();
  }

  List<int> dfs(int vertex) {
    if (graph.containsKey(vertex)) {
      Set<int> visited = {};
      dfsHelper(vertex, visited);
      return visited.toList();
    } else {
      return [];
    }
  }

  Set<int> dfsHelper(int vertex, Set<int> visited) {
    visited.add(vertex);
    for (var i in graph[vertex]!) {
      if (!visited.contains(i)) {
        dfsHelper(i, visited);
      }
    }
    return visited;
  }

  void display() {
    graph.forEach((key, value) {
      print('$key : $value');
    });
  }
}
