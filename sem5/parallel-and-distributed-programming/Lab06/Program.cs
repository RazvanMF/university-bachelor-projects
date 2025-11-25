using System;
using System.Diagnostics;
using Lab06;

public class MainClass
{
    public static void Main(string[] args)
    {
        try
        {
            int SIZE = 16;
            if (args.Count() == 1)
                SIZE = int.Parse(args[0]);

            Graph graph = new Graph(SIZE, true);
            Console.WriteLine(graph);

            Stopwatch stopwatch = Stopwatch.StartNew();

            var hasCycle = graph.IsHamiltonian();

            stopwatch.Stop();

            if (hasCycle)
            {
                Console.WriteLine("Hamiltonian Cycle Found: " + string.Join(", ", graph._hamiltonianPath));
            }
            else
            {
                Console.WriteLine("No Hamiltonian Cycle found.");
            }

            Console.WriteLine($"Time taken: {stopwatch.ElapsedMilliseconds} ms");
        }
        catch (Exception ex)
        {
            Console.WriteLine("An error occurred: " + ex.Message);
        }
    }
}
