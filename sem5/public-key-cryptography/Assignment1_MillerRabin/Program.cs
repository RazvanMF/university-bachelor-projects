namespace Assignment1_MillerRabin
{
    internal class Program
    {
        // miller rabin: take the number, subtract 1 and divide it repeatedly. s is the divisor, t is the ODD remainder, and we also need t in binary form
        // for our draft: primeFactor is x, power is 2^6, 2^7, ..., and modulo is 1209

        static private void Explanation()
        {
            Console.WriteLine("\nEXPLANATION: from this number, we subtract 1, then we repeatedly divide it by 2,\nin order to get s and t such that 2^s + t = number - 1");
            Console.WriteLine("\nafterwards, we compute several powers of 2^(2^x) modulo given number for all x from 0 to (number of bits in t) - 1, which would help for computing the larger powers,\nbut since we're doing it automatically, it's redundant (but still required for moodle)");
            Console.WriteLine("\nthen, we'll compute 2^(t*2^x) modulo given number, for all x from 1 to s inclusively. if we encounter (number - 1)\nas a result from our modulo operations, we're clear to continue the same operations for the base 3, and same for base 5");
            Console.WriteLine("\nif at any step we don't encounter (number - 1) as result, we can stop as the number is NOT prime.");
            Console.WriteLine("\nlastly, if at our first 2^t, the result is 1, the number is prime from the get-go");

            Console.ForegroundColor = ConsoleColor.DarkGreen;
            Console.Write("\n\n\tAFTER READING THIS, PRESS ANY KEY TO CONTINUE:");
            Console.ReadKey();
            Console.WriteLine();
            Console.WriteLine();
            Console.ForegroundColor = ConsoleColor.Gray;
        }

        static private int ComputePrimeModulo(int primeFactor, int power, int modulo)
        {
            if (power == 0)
                return 1;

            int result = primeFactor;
            while (power != 1)
            {
                result *= primeFactor;
                result %= modulo;
                power--;
            }
            return result;
        }

        static private Tuple<int, int, string> ComputeInitials(int number)
        {
            int startingPoint = number - 1;
            int s = 0;
            while (startingPoint % 2 == 0)
            {
                startingPoint /= 2;
                s++;
            }
            return Tuple.Create(s, startingPoint, Convert.ToString(startingPoint, 2));
        }

        static void Main(string[] args)
        {
            bool isPrime = false;

            int number;
            Console.Write("ENTER THE NUMBER FOR WHICH TO PERFORM THE MILLER-RABIN TEST: ");
            int.TryParse(Console.ReadLine(), out number);

            Explanation();

            Tuple<int, int, string> s_and_t_and_bits = ComputeInitials(number);
            Console.WriteLine($"['_'] s is {s_and_t_and_bits.Item1}");
            Console.WriteLine($"['_'] t is {s_and_t_and_bits.Item2}");
            Console.WriteLine($"['_'] bits in t are {s_and_t_and_bits.Item3} (number of bits is {s_and_t_and_bits.Item3.Length})");
            Console.WriteLine();

            Console.WriteLine($"POWERS OF 2 FOR ITERATION (k = 1, a = 2, all results mod {number})");
            for (int i = 0; i < s_and_t_and_bits.Item3.Length; i++)
            {
                Console.WriteLine($"['_'] {2}^(2 * {i}) % {number} is {ComputePrimeModulo(2, (int)Math.Pow(2, i), number)}");
            }
            Console.WriteLine($"(IF ANY POWER DOESN'T APPEAR HERE, AND IT'S REQUIRED IN MOODLE, REPLACE IT W/ \"x\", AS SEEN IN THE PDF)");
            Console.WriteLine();

            bool numberMinusOnePresent = false;
            Console.WriteLine($"POWERS OF BASE 2 RAISED TO x * {s_and_t_and_bits.Item2}, all results mod {number})");
            for (int i = 0; i <= s_and_t_and_bits.Item1; i++)
            {
                int result = ComputePrimeModulo(2, (int)Math.Pow(2, i) * s_and_t_and_bits.Item2, number);
                if (i == 0 && result == 1)
                {
                    isPrime = true;
                    break;
                }

                if (result == number - 1)
                    numberMinusOnePresent = true;
                Console.WriteLine($"['_'] {2}^({Math.Pow(2, i)} * {s_and_t_and_bits.Item2}) % {number} is {result}");
            }
            Console.WriteLine($"(IF ANY POWER DOESN'T APPEAR HERE, AND IT'S REQUIRED IN MOODLE, REPLACE IT W/ \"x\", AS SEEN IN THE PDF)");
            Console.WriteLine();

            // the premature case
            if (isPrime)
            {
                Console.ForegroundColor = ConsoleColor.Green;
                Console.WriteLine($"[^o^] {number} is prime");
                Console.ForegroundColor = ConsoleColor.Gray;
                Console.WriteLine("fill out any remaining cassettes w/ \"x\", as seen in the pdf");
                return;
            }

            if (!numberMinusOnePresent)
            {
                Console.ForegroundColor = ConsoleColor.DarkYellow;
                Console.WriteLine($"[ToT] {number} is NOT prime");
                Console.ForegroundColor = ConsoleColor.Gray;
                Console.WriteLine("fill out any remaining cassettes w/ \"x\", as seen in the pdf");
                return;
            }

            numberMinusOnePresent = false;
            Console.WriteLine($"POWERS OF BASE 3 RAISED TO x * {s_and_t_and_bits.Item2}, all results mod {number})");
            for (int i = 0; i <= s_and_t_and_bits.Item1; i++)
            {
                int result = ComputePrimeModulo(3, (int)Math.Pow(2, i) * s_and_t_and_bits.Item2, number);

                if (result == number - 1)
                    numberMinusOnePresent = true;
                Console.WriteLine($"['_'] {3}^({Math.Pow(2, i)} * {s_and_t_and_bits.Item2}) % {number} is {result}");
            }
            Console.WriteLine($"(IF ANY POWER DOESN'T APPEAR HERE, AND IT'S REQUIRED IN MOODLE, REPLACE IT W/ \"x\", AS SEEN IN THE PDF)");
            Console.WriteLine();

            if (!numberMinusOnePresent)
            {
                Console.ForegroundColor = ConsoleColor.DarkYellow;
                Console.WriteLine($"[ToT] {number} is NOT prime");
                Console.ForegroundColor = ConsoleColor.Gray;
                Console.WriteLine("fill out any remaining cassettes w/ \"x\", as seen in the pdf");
                return;
            }

            numberMinusOnePresent = false;
            Console.WriteLine($"POWERS OF BASE 5 RAISED TO x * {s_and_t_and_bits.Item2}, all results mod {number})");
            for (int i = 0; i <= s_and_t_and_bits.Item1; i++)
            {
                int result = ComputePrimeModulo(5, (int)Math.Pow(2, i) * s_and_t_and_bits.Item2, number);

                if (result == number - 1)
                    numberMinusOnePresent = true;
                Console.WriteLine($"['_'] {5}^({Math.Pow(2, i)} * {s_and_t_and_bits.Item2}) % {number} is {result}");
            }
            Console.WriteLine($"(IF ANY POWER DOESN'T APPEAR HERE, AND IT'S REQUIRED IN MOODLE, REPLACE IT W/ \"x\", AS SEEN IN THE PDF)");
            Console.WriteLine();

            if (!numberMinusOnePresent)
            {
                Console.ForegroundColor = ConsoleColor.DarkYellow;
                Console.WriteLine($"[ToT] {number} is NOT prime");
                Console.ForegroundColor = ConsoleColor.Gray;
                Console.WriteLine("fill out any remaining cassettes w/ \"x\", as seen in the pdf");
                return;
            }

            Console.ForegroundColor = ConsoleColor.Green;
            Console.WriteLine($"[^o^] {number} is prime");
            Console.ForegroundColor = ConsoleColor.Gray;
            Console.WriteLine("fill out any remaining cassettes w/ \"x\", as seen in the pdf");
        }
    }
}
