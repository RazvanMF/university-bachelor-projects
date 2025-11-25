namespace Assignment2
{
    internal class Program
    {
        static void Main(string[] args)
        {
            //PerformFermat(5699);
            PerformPollard(6161, 2, Function);
        }

        static void PerformFermat(int n)
        {
            int t0 = (int)Math.Floor(Math.Sqrt(n));
            Console.WriteLine("['_'] t0 is " + t0);
            Console.WriteLine();


            int t = -1, factor = -1, step = -1;
            bool found = false;
            for (int i = 0; i < 20; i++)
            {
                step = i;
                t = t0 + (i + 1);
                factor = t * t - n;
                Console.WriteLine("['_'] t^2 - n = " + (factor));
                if (Math.Sqrt(factor) % 1 == 0)
                {
                    Console.ForegroundColor = ConsoleColor.Green;
                    Console.WriteLine("[^o^] PERFECT SQUARE FOUND");
                    Console.ForegroundColor = ConsoleColor.Gray;
                    found = true;
                    break;
                }
                else
                {
                    Console.ForegroundColor = ConsoleColor.DarkYellow;
                    Console.WriteLine("[ToT] NO PERFECT SQUARE YET");
                    Console.ForegroundColor = ConsoleColor.Gray;
                }
                Console.WriteLine();
            }

            Console.WriteLine();
            if (found)
            {
                int s = (int)Math.Sqrt(factor);
                Console.WriteLine($"['_'] s = {s} and t = {t}");
                Console.WriteLine($"['_'] THE FACTORS ARE: {Math.Abs(s - t)} and {Math.Abs(s + t)}. PUT THEM IN INCREASING ORDER");
            }
            else
            {
                Console.Error.WriteLine("[X_X] TOTAL FAILURE. NOTHING FOUND.");
                Console.ForegroundColor = ConsoleColor.Red;
                Console.WriteLine("[X_X] TOTAL FAILURE. NOTHING FOUND.");
                Console.ForegroundColor = ConsoleColor.Gray;
            }
            Console.WriteLine("['_'] EXECUTION DONE. FILL UNCOMPLETED WITH x");
        }
        static void PerformPollard(int n, int x0, Func<int, int> function)
        {
            int tortoiseSpeed = 1, hareSpeed = 2;

            int tortoise = x0;
            int hare = tortoise;
            int d = 1;

            while (d == 1)
            {
                tortoise = function(tortoise) % n;
                hare = function(function(hare) % n) % n;
                d = GCD(Math.Abs(tortoise - hare), n);
                Console.WriteLine($"['_'] GCD(|x{hareSpeed} - x{tortoiseSpeed}|, n) = {d}");
                tortoiseSpeed++; hareSpeed += 2;
                if (d != 1)
                {
                    Console.ForegroundColor = ConsoleColor.Green;
                    Console.WriteLine($"[^o^] GCD DIFFERENT THAN 1 FOUND!");
                    Console.ForegroundColor = ConsoleColor.Gray;
                }
                else
                {
                    Console.ForegroundColor = ConsoleColor.DarkYellow;
                    Console.WriteLine($"[ToT] GCD DIFFERENT THAN 1 STILL NOT FOUND...");
                    Console.ForegroundColor = ConsoleColor.Gray;
                }
                Console.WriteLine();
            }

            int element = 2;
            for (int i = 0; i <= hare; i++)
            {
                element = function(element) % n;
                Console.WriteLine($"['_'] x{i + 1} = {element}");
            }
            Console.WriteLine();

            if (d == n)
            {
                Console.ForegroundColor = ConsoleColor.Red;
                Console.WriteLine($"[X_X] TOTAL FAILURE.");
                Console.ForegroundColor = ConsoleColor.Gray;
            }
            else
            {
                Console.WriteLine($"['_'] THE FACTORS ARE: {d} AND {n / d}. PUT THEM IN INCREASING ORDER");
            }
        }

        static int GCD(int x, int y)
        {
            int remainder = x % y;
            if (x == 0)
                return y;


            while (y != 0)
            {
                remainder = x % y;
                x = y;
                y = remainder;
            }
            return x;
        }

        static int Function(int x)
        {
            return x * x + 1;
        }
    }
}
