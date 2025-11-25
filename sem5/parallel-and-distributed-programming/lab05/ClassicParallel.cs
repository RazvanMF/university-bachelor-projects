using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace lab05
{
    internal class ClassicParallel
    {
        List<int> poly1 = new List<int>();
        List<int> poly2 = new List<int>();
        int[] polyResult = new int[2];

        public ClassicParallel(List<int> poly1, List<int> poly2)
        {
            this.poly1 = poly1;
            this.poly2 = poly2;
            this.polyResult = new int[poly1.Count + poly2.Count - 1];
        }

        public List<int> Execute()
        {
            Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.INFO, "PERFORMING CLASSIC PARALLEL POLYNOMIAL MULTIPLICATION...");
            if (poly1.Count <= 32 && poly2.Count <= 32)
            {
                Console.WriteLine($"\t{Utils.GetStringPolynomial(poly1)}");
                Console.WriteLine($"\t{Utils.GetStringPolynomial(poly2)}");
            }

            List<object> locker = new List<object>(poly1.Count + poly2.Count - 1);
            while (locker.Count < locker.Capacity) locker.Add(new object());

            Parallel.For(0, poly1.Count, i =>
            {
                for (int j = 0; j < poly2.Count; j++)
                    lock (locker[i + j])
                        polyResult[i + j] += poly1[i] * poly2[j];
            });

            if (polyResult.Count() <= 64)
            {
                Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.INFO, "CLASSIC PARALLEL RESULT: ");
                Console.WriteLine($"\t{Utils.GetStringPolynomial(polyResult.ToList())}");
            }

            return polyResult.ToList();
        }

        public List<int> ExecuteSilent()
        {
            List<object> locker = new List<object>(poly1.Count + poly2.Count - 1);
            while (locker.Count < locker.Capacity) locker.Add(new object());

            Parallel.For(0, poly1.Count, i =>
            {
                for (int j = 0; j < poly2.Count; j++)
                    lock (locker[i + j])
                        polyResult[i + j] += poly1[i] * poly2[j];
            });

            return polyResult.ToList();
        }
    }
}
