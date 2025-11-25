using System;
using System.Collections.Concurrent;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace Lab06;

public class Graph
{
    public Dictionary<int, List<int>> Data { get; private set; }

    private volatile bool _foundHamiltonianCycle;
    public List<int> _hamiltonianPath;

    public Graph()
    {
        Data = new Dictionary<int, List<int>>();
    }

    public Graph(int size, bool hamiltonian)
    {
        Data = new Dictionary<int, List<int>>();
        if (hamiltonian)
            FillGuaranteedCycle(size);
        else
            Fill(size);
    }

    public Graph(string filename)
    {
        Data = new Dictionary<int, List<int>>();
        ReadFromFile(filename);
    }

    public List<int> GetVertices()
    {
        return Data.Keys.ToList();
    }

    public List<int> GetNeighbors(int v)
    {
        return Data.ContainsKey(v) ? Data[v] : new List<int>();
    }

    public int GetSize()
    {
        return Data.Count;
    }

    private void ReadFromFile(string filename)
    {
        try
        {
            var lines = File.ReadAllLines(filename);
            foreach (var line in lines)
            {
                var parts = line.Split("->");
                var key = int.Parse(parts[0]);
                var values = parts[1].Split(", ").Select(int.Parse).ToList();
                Data[key] = values;
            }
        }
        catch (IOException e)
        {
            throw new Exception("Error reading file", e);
        }
    }

    public void WriteToFile(string filename)
    {
        try
        {
            var lines = Data.Select(entry =>
                $"{entry.Key}->{string.Join(", ", entry.Value)}");

            File.WriteAllLines(filename, lines);
        }
        catch (IOException e)
        {
            throw new Exception("Error writing to file", e);
        }
    }

    private void Fill(int n)
    {
        if (n <= 0) throw new ArgumentException("Size must be positive.");

        var rand = new Random();
        for (int i = 0; i < n; i++)
        {
            var neighbors = new HashSet<int>();

            // Ensure at least one neighbor and no self-loops
            while (neighbors.Count < Math.Min(n - 1, 3))
            {
                int neighbor = rand.Next(0, n);
                if (neighbor != i)
                    neighbors.Add(neighbor);
            }

            Data[i] = neighbors.ToList();
        }
    }

    private void FillGuaranteedCycle(int n)
    {
        if (n <= 0) throw new ArgumentException("Size must be positive.");

        var rand = new Random();
        for (int i = 0; i < n; i++)
        {
            var neighbors = new HashSet<int>();

            // Add the next vertex in the cycle

            // Add additional random neighbors
            while (neighbors.Count < Math.Min(n - 1, 3) - 1)
            {
                int neighbor = rand.Next(0, n);
                if (neighbor != i && neighbor != (i + 1) % n)
                    neighbors.Add(neighbor);
            }
            neighbors.Add((i + 1) % n);

            Data[i] = neighbors.ToList();
        }
    }

    //public bool IsHamiltonian()
    //{
    //    _foundHamiltonianCycle = false;
    //    _hamiltonianPath = null;

    //    var initialPath = new List<int> { 0 };
    //    var visited = new HashSet<int> { 0 };

    //    var tasks = new List<Task>();
    //    foreach (var neighbor in GetNeighbors(0))
    //    {
    //        var path = new List<int>(initialPath) { neighbor };
    //        var localVisited = new HashSet<int>(visited) { neighbor };
    //        tasks.Add(Task.Run(() => FindHamiltonianPath(neighbor, path, localVisited)));
    //    }

    //    Task.WaitAll(tasks.ToArray());
    //    return _foundHamiltonianCycle;
    //}

    public bool IsHamiltonian()
    {
        _foundHamiltonianCycle = false;
        _hamiltonianPath = null;

        var initialPath = new List<int> { 0 };
        var visited = new HashSet<int> { 0 };

        // Use a ConcurrentBag to track tasks
        var neighbors = GetNeighbors(0);

        Parallel.ForEach(neighbors, (neighbor, state) =>
        {
            if (_foundHamiltonianCycle)
            {
                state.Break(); // Stop further exploration
                return;
            }

            var path = new List<int>(initialPath) { neighbor };
            var localVisited = new HashSet<int>(visited) { neighbor };
            FindHamiltonianPath(neighbor, path, localVisited);

            if (_foundHamiltonianCycle)
                state.Break(); // Terminate remaining iterations
        });

        return _foundHamiltonianCycle;
    }

    //private void FindHamiltonianPath(int currentVertex, List<int> path, HashSet<int> visited)
    //{
    //    if (_foundHamiltonianCycle) return;

    //    if (path.Count == GetSize())
    //    {
    //        // Check if the last vertex connects to the first to form a cycle
    //        if (GetNeighbors(currentVertex).Contains(path[0]))
    //        {
    //            _foundHamiltonianCycle = true;
    //            path.Add(path[0]); // Complete the cycle
    //            _hamiltonianPath = new List<int>(path);
    //        }
    //        return;
    //    }

    //    foreach (var neighbor in GetNeighbors(currentVertex))
    //    {
    //        if (!visited.Contains(neighbor))
    //        {
    //            path.Add(neighbor);
    //            visited.Add(neighbor);

    //            FindHamiltonianPath(neighbor, path, visited);

    //            if (_foundHamiltonianCycle) return;

    //            // Backtrack
    //            path.RemoveAt(path.Count - 1);
    //            visited.Remove(neighbor);
    //        }
    //    }
    //}

    private void FindHamiltonianPath(int currentVertex, List<int> path, HashSet<int> visited)
    {
        if (_foundHamiltonianCycle) return;

        if (path.Count == GetSize())
        {
            // Check if the last vertex connects to the first to form a cycle
            if (GetNeighbors(currentVertex).Contains(path[0]))
            {
                _foundHamiltonianCycle = true;
                path.Add(path[0]); // Complete the cycle
                _hamiltonianPath = new List<int>(path);
            }
            return;
        }

        var neighbors = GetNeighbors(currentVertex)
            .Where(neighbor => !visited.Contains(neighbor))
            .ToList();

        Parallel.ForEach(neighbors, (neighbor, state) =>
        {
            if (_foundHamiltonianCycle)
            {
                state.Break(); // Stop further exploration
                return;
            }

            // Create a new local copy of the path and visited set for the task
            var localPath = new List<int>(path) { neighbor };
            var localVisited = new HashSet<int>(visited) { neighbor };

            FindHamiltonianPath(neighbor, localPath, localVisited);

            if (_foundHamiltonianCycle)
            {
                state.Break(); // Stop other tasks
            }
        });
    }

    public List<int> GetHamiltonianCycle()
    {
        return _hamiltonianPath;
    }

    public override string ToString()
    {
        return string.Join("\n", Data.Select(entry =>
            $"{entry.Key}->{string.Join(", ", entry.Value)}"));
    }
}
