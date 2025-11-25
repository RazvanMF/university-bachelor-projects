namespace Lab_03
{
    internal class Program
    {
        static int startingPoint = 2;
        static int n;
        static Dictionary<int, int> keyValuePairs = new Dictionary<int, int>();

        static void Explication()
        {
            Console.WriteLine("the algorithm takes n (integer to be factored), a starting point and a function (polynomial) as user input.");
        }

        static void PrepareParameters()
        {
            Console.Write("PLEASE GIVE THE NUMBER FOR WHICH TO CALCULATE POLLARD'S RHO: ");
            int.TryParse(Console.ReadLine(), out n);
            Console.Write("PLEASE GIVE THE STARTING POINT (DEFAULT IS 2): ");
            int.TryParse(Console.ReadLine(), out startingPoint);

            Console.Write("PLEASE GIVE THE DEGREE OF THE POLYNOMIAL: ");
            int maxPow;
            int.TryParse(Console.ReadLine(), out maxPow);

            for (int i = maxPow; i >= 0; i--)
            {
                Console.Write($"PLEASE GIVE x^{i}'s COEFFICIENT (INPUT 0 IF YOU WANT TO OMIT IT): ");
                int localPow;
                int.TryParse(Console.ReadLine(), out localPow);
                keyValuePairs[i] = localPow;
            }
        }

        static int ExplicitFunction(int x)
        {
            int result = 0;
            foreach (int factor in keyValuePairs.Keys)
            {
                result += (int)Math.Pow(x, factor) * keyValuePairs[factor];
            }
            return result;
        }



        static int PollardRho(Func<int, int> function)
        {
            int x = startingPoint;
            int y = x;
            int d = 1;

            while (d == 1)
            {
                x = function(x) % n;
                y = function(function(y) % n) % n;
                d = GCD(Math.Abs(x - y), n);
            }

            if (d == n)
                return -1;
            else
                return d;
        }

        static int DefaultFunction(int x)
        {
            return (x * x + 1);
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

        static void Main(string[] args)
        {
            Explication();
            PrepareParameters();
            int solution = PollardRho(ExplicitFunction);

            if (solution == -1)
            {
                Console.ForegroundColor = ConsoleColor.DarkYellow;
                Console.WriteLine("[ToT] FAILURE.");
                Console.ForegroundColor = ConsoleColor.Gray;
                Console.WriteLine("['_'] RETRYING WITH DEFAULT VALUES...");

                startingPoint = 2;
                solution = PollardRho(DefaultFunction);
                if (solution == -1)
                {
                    Console.ForegroundColor = ConsoleColor.DarkYellow;
                    Console.WriteLine("[ToT] FAILURE.");
                    Console.ForegroundColor = ConsoleColor.Gray;
                }
                else
                {
                    Console.ForegroundColor = ConsoleColor.Green;
                    Console.WriteLine("[^o^] SUCCESS.");
                    Console.ForegroundColor = ConsoleColor.Gray;
                    Console.WriteLine($"['_'] p = {solution}, q = {n / solution}");
                }
            }
            else
            {
                Console.ForegroundColor = ConsoleColor.Green;
                Console.WriteLine("[^o^] SUCCESS.");
                Console.ForegroundColor = ConsoleColor.Gray;
                Console.WriteLine($"['_'] p = {solution}, q = {n / solution}");
            }
        }
    }
}
