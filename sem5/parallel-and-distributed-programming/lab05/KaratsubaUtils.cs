using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace lab05
{
    internal class KaratsubaUtils
    {
        static public List<int> AddPolynomials(List<int> A, List<int> B)
        {
            int n = Math.Max(A.Count, B.Count);
            var result = new List<int>(new int[n]);
            for (int i = 0; i < n; i++)
            {
                int a = i < A.Count ? A[i] : 0;
                int b = i < B.Count ? B[i] : 0;
                result[i] = a + b;
            }
            return result;
        }

        static public List<int> SubtractPolynomials(List<int> A, List<int> B)
        {
            int n = Math.Max(A.Count, B.Count);
            var result = new List<int>(new int[n]);
            for (int i = 0; i < n; i++)
            {
                int a = i < A.Count ? A[i] : 0;
                int b = i < B.Count ? B[i] : 0;
                result[i] = a - b;
            }
            return result;
        }

        static public void AddToResult(List<int> result, List<int> poly, int position)
        {
            for (int i = 0; i < poly.Count; i++)
            {
                result[i + position] += poly[i];
            }
        }
    }
}
