using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace lab05
{
    internal class KaratsubaParallel
    {
        List<int> poly1 = new List<int>();
        List<int> poly2 = new List<int>();
        List<int> polyResult = new List<int>();

        public KaratsubaParallel(List<int> poly1, List<int> poly2)
        {
            this.poly1 = poly1;
            this.poly2 = poly2;
        }

        List<int> KaratsubaMultiply(List<int> A, List<int> B)
        {
            int n = Math.Max(A.Count, B.Count);
            if (n <= 128)
            {
                ClassicParallel baseMultiplier = new ClassicParallel(A, B);
                return baseMultiplier.ExecuteSilent();
            }

            while (A.Count < n) A.Add(0);
            while (B.Count < n) B.Add(0);
            if (n % 2 != 0)
            {
                A.Add(0);
                B.Add(0);
                n++;
            }

            int half = n / 2;

            var A_low = A.GetRange(0, half);
            var A_high = A.GetRange(half, n - half);
            var B_low = B.GetRange(0, half);
            var B_high = B.GetRange(half, n - half);
            var A_sum = KaratsubaUtils.AddPolynomials(A_low, A_high);
            var B_sum = KaratsubaUtils.AddPolynomials(B_low, B_high);

            List<int> Z0 = null, Z1 = null, Z2 = null;

            Parallel.Invoke(
                () => Z0 = KaratsubaMultiply(A_low, B_low),
                () => Z2 = KaratsubaMultiply(A_high, B_high),
                () => Z1 = KaratsubaMultiply(A_sum, B_sum)
            );

            Z1 = KaratsubaUtils.SubtractPolynomials(Z1, KaratsubaUtils.AddPolynomials(Z0, Z2));
            var result = new List<int>(new int[2 * n]);
            KaratsubaUtils.AddToResult(result, Z0, 0);
            KaratsubaUtils.AddToResult(result, Z1, half);
            KaratsubaUtils.AddToResult(result, Z2, 2 * half);

            while (result.Count > 1 && result[^1] == 0)
                result.RemoveAt(result.Count - 1);

            return result;
        }

        public List<int> Execute()
        {
            Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.INFO, "PERFORMING KARATSUBA PARALLEL POLYNOMIAL MULTIPLICATION...");
            if (poly1.Count <= 32 && poly2.Count <= 32)
            {
                Console.WriteLine($"\t{Utils.GetStringPolynomial(poly1)}");
                Console.WriteLine($"\t{Utils.GetStringPolynomial(poly2)}");
            }

            polyResult = KaratsubaMultiply(poly1, poly2);
            if (polyResult.Count <= 64)
            {
                Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.INFO, "KARATSUBA PARALLEL RESULT: ");
                Console.WriteLine($"\t{Utils.GetStringPolynomial(polyResult.ToList())}");
            }

            return polyResult;
        }
    }
}
