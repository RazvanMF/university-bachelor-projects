using System.Collections;

namespace LAB_02
{
    internal class Program
    {

        class SelfHashTable
        {
            int size = 12;
            List<List<string>> memory = new List<List<string>>();

            public SelfHashTable() 
            {
                for (int i = 0; i < size; i++)
                {
                    memory.Add(new List<string>());
                }
            }

            public Tuple<int, int>? Insert(string toAdd)
            {
                Tuple<int, int> finalposition;
                int position = Math.Abs(toAdd.GetHashCode()) % size;
                if (Exists(toAdd) == null)
                {
                    memory[position].Add(toAdd);
                    return new Tuple<int, int>(position, memory[position].IndexOf(toAdd));
                }
                return null;
            }

            public string? Search(Tuple<int, int> position)
            {
                return memory[position.Item1].ElementAtOrDefault(position.Item2);
            }

            public Tuple<int, int>? Exists(string toFind)
            {
                int position = Math.Abs(toFind.GetHashCode()) % size;
                string searched = memory[position].Where(element => element == toFind).FirstOrDefault();
                if (searched != null)
                    return new Tuple<int, int>(position, memory[position].IndexOf(searched));
                return null;
            }

            public bool Remove(Tuple<int, int> toRemove)
            {
                int position = Math.Abs(toRemove.GetHashCode()) % size;
                if (Search(toRemove) != null)
                {
                    memory[toRemove.Item1].RemoveAt(toRemove.Item2);
                    return true;
                }
                return false;
            }

        }

        static void Main(string[] args)
        {
            SelfHashTable ht = new SelfHashTable();
            // int a, b, variable
            // string stringvar
            // a = 10, b = 42, variable = -1, stringvar = "hell on earth"

            var variable1 = ht.Insert("a");
            var variable2 = ht.Insert("b");
            var variable3 = ht.Insert("variable");
            var variable4 = ht.Insert("stringvar");
            var constant1 = ht.Insert("10");
            var constant2 = ht.Insert("42");
            var constant3 = ht.Insert("-1");
            var constant4 = ht.Insert("hell on earth");

            Console.WriteLine(ht.Search(variable4));
            Console.WriteLine(ht.Search(constant4));

            ht.Remove(variable1);
            ht.Remove(constant1);

            Console.WriteLine(ht.Search(variable1));
            Console.WriteLine(ht.Search(constant1));

        }
    }
}
