namespace assignment2
{
    internal class Program
    {
        /// <summary>
        /// A function that computes the prime factors of any number.
        /// </summary>
        /// <param name="number">the number for which we want to calculate the prime factors.</param>
        /// <returns>A list of prime factors to the given parameter.</returns>
        static List<int> RetrievePrimeFactors(int number)
        {
            if (number < 1)
            {
                throw new ArgumentException("[X_X] ERROR: input must be positive and not zero");
            }

            List<int> primeFactors = new List<int>();

            // begin with 2, so that we can then increment the divisor by 2 (as we'll only work with odd natural numbers from then on)
            int divisor = 2;
            if (number % divisor == 0)
            {
                primeFactors.Add(divisor);
                while (number % divisor == 0)
                    number /= divisor;
            }
            divisor++;

            // while we can still divide the number, divide it by the current divisor, and memorize the factor.
            while (number != 1)
            {
                if (number % divisor == 0)
                {
                    primeFactors.Add(divisor);
                    while (number % divisor == 0)
                        number /= divisor;
                }
                divisor += 2;
            }
            return primeFactors;
        }
        /// <summary>
        /// Function that computes the number of positive integer up to 'n', relatively prime to said 'n'.
        /// In other words, the number of all numbers k, for which gcd(n, k) = 1.
        /// </summary>
        /// <param name="number">'n', for which we want to calculate the number of relative primes.</param>
        /// <returns>the number of relatively prime numbers to 'n'.</returns>
        static double Euler(int number)
        {
            if (number < 1)
            {
                throw new ArgumentException("[X_X] ERROR: input must be positive and not zero");
            }

            List<int> primeFactors = RetrievePrimeFactors(number);
            double result = number * 1.0;
            foreach (int primeFactor in primeFactors)
            {
                result *= (1 - 1.0 / primeFactor);  // course 2, slide 21
            }
            return Math.Floor(result);
        }
        static void Main(string[] args)
        {
            int value = 8, bound = 512;
            List<int> results = new List<int>();
            bool explicitResults = true;
            for (int i = 1; i < bound; i++)
            {
                int result = (int)Euler(i);
                if (result == value)
                    results.Add(i);

                if (explicitResults)
                {
                    Console.WriteLine($"['_'] FOR NUMBER {i}, φ({i}) = {result}");
                }
            }

            if (explicitResults)
                Console.WriteLine();
            Console.Write("['_'] Final results: ");
            results.ForEach(e => Console.Write(e + " "));

        }
    }
}
