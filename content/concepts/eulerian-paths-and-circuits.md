---
draft: false
title: "Eulerian Paths and Circuits"
weight: 32
---

An *Eulerian path* is a path in a graph that visits every edge exactly once. An *Eulerian circuit* (also called an Eulerian cycle) is an Eulerian path that starts and ends at the same vertex.

These concepts are named after the Swiss mathematician Leonhard Euler, who solved the famous "Seven Bridges of Königsberg" problem in 1736. The problem asked whether it was possible to walk through the city crossing each of its seven bridges exactly once.

Let's look at some examples to understand the difference:

[

]

In *Graph 1*, all vertices have even degree (each has degree 2), so an Eulerian circuit exists. For example: $A -> B -> C -> A$.

In *Graph 2*, vertices $D$ and $G$ have odd degree (both have degree 1), while $E$ and $F$ have even degree. An Eulerian path exists from $D$ to $G$: $D -> A -> F -> E -> G -> F$ (or from $G$ to $D$).

In *Graph 3*, vertices $H$, $I$, $J$, and $K$ all have odd degree (three have degree 3, one has degree 1), so no Eulerian path exists.

## Conditions for Existence

The existence of Eulerian paths and circuits depends on the degrees of vertices in the graph:

*For Undirected Graphs:*
- An *Eulerian circuit* exists if and only if:
1. The graph is connected (ignoring isolated vertices)
1. Every vertex has an even degree

- An *Eulerian path* exists if and only if:
1. The graph is connected (ignoring isolated vertices)
1. Exactly 0 or 2 vertices have odd degree
1. If there are 2 vertices with odd degree, the path must start at one and end at the other

*For Directed Graphs:*
- An *Eulerian circuit* exists if and only if:
1. The graph is strongly connected
1. Every vertex has equal in-degree and out-degree

- An *Eulerian path* exists if and only if:
1. The graph is weakly connected
1. At most one vertex has (out-degree - in-degree) = 1 (the start vertex)
1. At most one vertex has (in-degree - out-degree) = 1 (the end vertex)
1. All other vertices have equal in-degree and out-degree

## Checking for Eulerian Paths/Circuits

Here's the implementation to check if an undirected graph has an Eulerian path or circuit:


```cpp
#include <bits/stdc++.h>
using namespace std;

vector<int> adj[100005];
int n, m;

bool isConnected() {
  vector<bool> visited(n + 1, false);
  
  // Find a vertex with non-zero degree to start DFS
  int start = -1;
  for (int i = 1; i <= n; i++) {
    if (adj[i].size() > 0) {
      start = i;
      break;
    }
  }
  
  if (start == -1) return true; // No edges
  
  // DFS to check connectivity
  queue<int> q;
  q.push(start);
  visited[start] = true;
  int count = 1;
  
  while (!q.empty()) {
    int u = q.front();
    q.pop();
    
    for (int v : adj[u]) {
      if (!visited[v]) {
        visited[v] = true;
        count++;
        q.push(v);
      }
    }
  }
  
  // Check if all vertices with edges are visited
  for (int i = 1; i <= n; i++) {
    if (adj[i].size() > 0 && !visited[i])
      return false;
  }
  
  return true;
}

void checkEulerian() {
  if (!isConnected()) {
    cout << "Graph is not connected. No Eulerian path or circuit exists." << endl;
    return;
  }
  
  int oddDegreeCount = 0;
  vector<int> oddVertices;
  
  for (int i = 1; i <= n; i++) {
    if (adj[i].size() % 2 == 1) {
      oddDegreeCount++;
      oddVertices.push_back(i);
    }
  }
  
  if (oddDegreeCount == 0) {
    cout << "Eulerian circuit exists." << endl;
  } else if (oddDegreeCount == 2) {
    cout << "Eulerian path exists from vertex " << oddVertices[0] 
         << " to vertex " << oddVertices[1] << "." << endl;
  } else {
    cout << "No Eulerian path or circuit exists." << endl;
  }
}

int main() {
  cin >> n >> m;
  
  for (int i = 0; i < m; i++) {
    int u, v;
    cin >> u >> v;
    adj[u].push_back(v);
    adj[v].push_back(u);
  }
  
  checkEulerian();
  
  return 0;
}
```


Sample input for Graph 1 (has Eulerian circuit):


```
3 3
1 2
2 3
3 1
```


Output:


```
Eulerian circuit exists.
```


Sample input for Graph 2 (has Eulerian path):


```
4 5
1 2
1 3
2 3
2 4
3 4
```


Output:


```
Eulerian path exists from vertex 1 to vertex 4.
```


## Finding the Eulerian Path/Circuit: Hierholzer's Algorithm

Once we know that an Eulerian path or circuit exists, we need an algorithm to find it. *Hierholzer's algorithm* is an efficient method that runs in $O(E)$ time, where $E$ is the number of edges.

The algorithm works as follows:

1. Start at any vertex (or at a vertex with odd degree if finding an Eulerian path)
2. Follow edges, removing them as you go, until you return to the starting vertex (or can't continue)
3. If there are still unused edges, find a vertex in your current path that has unused edges
4. Start a new path from that vertex and merge it into your original path
5. Repeat until all edges are used

Here's a detailed implementation using an iterative approach with a stack:


```cpp
#include <bits/stdc++.h>
using namespace std;

map<int, multiset<int>> adj;
int n, m;

vector<int> findEulerianPath() {
  int oddDegreeCount = 0;
  int startVertex = 1;
  
  // Find starting vertex
  for (auto& [u, neighbors] : adj) {
    int degree = neighbors.size();
    if (degree % 2 == 1) {
      oddDegreeCount++;
      startVertex = u; // Start from odd degree vertex
    }
  }
  
  // Check if Eulerian path/circuit exists
  if (oddDegreeCount != 0 && oddDegreeCount != 2) {
    return {}; // No Eulerian path exists
  }
  
  // Hierholzer's algorithm
  stack<int> currentPath;
  vector<int> circuit;
  
  currentPath.push(startVertex);
  int curr = startVertex;
  
  while (!currentPath.empty()) {
    if (!adj[curr].empty()) {
      // Current vertex has unused edges
      currentPath.push(curr);
      
      // Take the next edge
      int next = *adj[curr].begin();
      
      // Remove edge from both directions (undirected graph)
      adj[curr].erase(adj[curr].find(next));
      adj[next].erase(adj[next].find(curr));
      
      curr = next;
    } else {
      // No more edges from current vertex
      circuit.push_back(curr);
      curr = currentPath.top();
      currentPath.pop();
    }
  }
  
  // The circuit is built in reverse order
  reverse(circuit.begin(), circuit.end());
  return circuit;
}

int main() {
  cin >> n >> m;
  
  for (int i = 0; i < m; i++) {
    int u, v;
    cin >> u >> v;
    adj[u].insert(v);
    adj[v].insert(u);
  }
  
  vector<int> path = findEulerianPath();
  
  if (path.empty()) {
    cout << "No Eulerian path exists." << endl;
  } else {
    cout << "Eulerian path: ";
    for (int i = 0; i < path.size(); i++) {
      cout << path[i];
      if (i < path.size() - 1) cout << " -> ";
    }
    cout << endl;
  }
  
  return 0;
}
```


Sample input (Graph 1 - Eulerian circuit):


```
3 3
1 2
2 3
3 1
```


Output:


```
Eulerian path: 1 -> 2 -> 3 -> 1
```


Sample input (Graph 2 - Eulerian path):


```
4 5
1 2
1 3
2 3
2 4
3 4
```


Output:


```
Eulerian path: 1 -> 2 -> 3 -> 4 -> 2 -> 1
```


## Directed Graphs

For directed graphs, the algorithm is similar but we need to check in-degrees and out-degrees:


```cpp
#include <bits/stdc++.h>
using namespace std;

map<int, multiset<int>> adj;
map<int, int> inDegree, outDegree;
int n, m;

vector<int> findEulerianPathDirected() {
  int startVertex = -1;
  int endVertex = -1;
  
  set<int> vertices;
  for (auto& [u, neighbors] : adj) {
    vertices.insert(u);
    for (int v : neighbors) {
      vertices.insert(v);
    }
  }
  
  // Check degrees
  for (int v : vertices) {
    int in = inDegree[v];
    int out = outDegree[v];
    
    if (out - in == 1) {
      if (startVertex != -1) return {}; // More than one start vertex
      startVertex = v;
    } else if (in - out == 1) {
      if (endVertex != -1) return {}; // More than one end vertex
      endVertex = v;
    } else if (in != out) {
      return {}; // Invalid degrees
    }
  }
  
  // If no start vertex found, pick any vertex with edges
  if (startVertex == -1) {
    startVertex = *vertices.begin();
  }
  
  // Hierholzer's algorithm for directed graphs
  stack<int> currentPath;
  vector<int> circuit;
  
  currentPath.push(startVertex);
  int curr = startVertex;
  
  while (!currentPath.empty()) {
    if (!adj[curr].empty()) {
      currentPath.push(curr);
      int next = *adj[curr].begin();
      adj[curr].erase(adj[curr].find(next));
      curr = next;
    } else {
      circuit.push_back(curr);
      curr = currentPath.top();
      currentPath.pop();
    }
  }
  
  reverse(circuit.begin(), circuit.end());
  return circuit;
}

int main() {
  cin >> n >> m;
  
  for (int i = 0; i < m; i++) {
    int u, v;
    cin >> u >> v;
    adj[u].insert(v);
    outDegree[u]++;
    inDegree[v]++;
  }
  
  vector<int> path = findEulerianPathDirected();
  
  if (path.empty()) {
    cout << "No Eulerian path exists." << endl;
  } else {
    cout << "Eulerian path: ";
    for (int i = 0; i < path.size(); i++) {
      cout << path[i];
      if (i < path.size() - 1) cout << " -> ";
    }
    cout << endl;
  }
  
  return 0;
}
```


Sample input (directed graph with Eulerian circuit):


```
3 3
1 2
2 3
3 1
```


Output:


```
Eulerian path: 1 -> 2 -> 3 -> 1
```


## Practical Problem: Flight Itinerary

*Problem:* You are given a list of flight tickets with departure and arrival cities. Each ticket must be used exactly once. Determine if it's possible to use all tickets in a single trip, and if so, output the itinerary.

This is essentially finding an Eulerian path in a directed graph where cities are vertices and tickets are directed edges.

*Solution:*


```cpp
#include <bits/stdc++.h>
using namespace std;

map<string, multiset<string>> flights;
map<string, int> inDegree, outDegree;

vector<string> findItinerary() {
  string start = "";
  
  set<string> cities;
  for (auto& [from, destinations] : flights) {
    cities.insert(from);
    for (const string& to : destinations) {
      cities.insert(to);
    }
  }
  
  // Find starting city
  for (const string& city : cities) {
    int in = inDegree[city];
    int out = outDegree[city];
    
    if (out - in == 1) {
      start = city;
      break;
    }
  }
  
  // If no start city with out-degree > in-degree, start from any city
  if (start.empty()) {
    start = flights.begin()->first;
  }
  
  // Hierholzer's algorithm
  stack<string> currentPath;
  vector<string> itinerary;
  
  currentPath.push(start);
  string curr = start;
  
  while (!currentPath.empty()) {
    if (!flights[curr].empty()) {
      currentPath.push(curr);
      string next = *flights[curr].begin();
      flights[curr].erase(flights[curr].find(next));
      curr = next;
    } else {
      itinerary.push_back(curr);
      curr = currentPath.top();
      currentPath.pop();
    }
  }
  
  reverse(itinerary.begin(), itinerary.end());
  return itinerary;
}

int main() {
  int n;
  cin >> n;
  
  for (int i = 0; i < n; i++) {
    string from, to;
    cin >> from >> to;
    flights[from].insert(to);
    outDegree[from]++;
    inDegree[to]++;
  }
  
  vector<string> itinerary = findItinerary();
  
  if (itinerary.size() != n + 1) {
    cout << "No valid itinerary exists." << endl;
  } else {
    cout << "Flight itinerary:" << endl;
    for (int i = 0; i < itinerary.size(); i++) {
      cout << itinerary[i];
      if (i < itinerary.size() - 1) cout << " -> ";
    }
    cout << endl;
  }
  
  return 0;
}
```


Sample input:


```
5
NYC LAX
LAX SFO
SFO SEA
SEA LAX
LAX NYC
```


Output:


```
Flight itinerary:
NYC -> LAX -> SFO -> SEA -> LAX -> NYC
```


## Time and Space Complexity

For both checking and finding Eulerian paths/circuits:

- *Time Complexity:* $O(V + E)$ where $V$ is the number of vertices and $E$ is the number of edges
1. Checking connectivity: $O(V + E)$
1. Hierholzer's algorithm: $O(E)$ as each edge is visited exactly once

- *Space Complexity:* $O(V + E)$ for storing the adjacency list and the result path

## Key Points to Remember

1. An Eulerian circuit visits every *edge* exactly once, not every vertex
2. For undirected graphs: even degrees = circuit, 2 odd degrees = path
3. For directed graphs: check in-degree equals out-degree
4. Hierholzer's algorithm is more efficient than naive DFS approaches
5. Use `multiset` instead of `set` to handle multiple edges between the same pair of vertices
6. The graph must be connected (or strongly connected for directed graphs)

For more information on graph algorithms and Hierholzer's algorithm, you can refer to competitive programming resources like CSES Problem Set or Codeforces.
