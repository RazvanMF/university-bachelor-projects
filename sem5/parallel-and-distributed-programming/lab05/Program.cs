using System.Diagnostics;
using System.Security.Cryptography;

namespace lab05
{
    internal class Program
    {

        static void Main(string[] args)
        {
            List<int> poly1 = new List<int>();
            List<int> poly2 = new List<int>();
            int poly1Size = 16384;
            int poly2Size = 16384;
            for (int i = 0; i < poly1Size; i++)
            {
                poly1.Add(RandomNumberGenerator.GetInt32(-32, 32));
            }

            for (int i = 0; i < poly2Size; i++)
            {
                poly2.Add(RandomNumberGenerator.GetInt32(-32, 32));
            }

            Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.INFO, $"SIZES FOR poly1: {poly1Size} AND poly2: {poly2Size}");
            Console.WriteLine();

            DateTime beforeCSEQ = DateTime.Now;
            ClassicSequential cSEQ = new ClassicSequential(poly1, poly2);
            var cSEQResult = cSEQ.Execute();
            DateTime afterCSEQ = DateTime.Now;
            Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.INFO, $"ELAPSED TIME FOR CLASSIC SEQUENTIAL: {afterCSEQ - beforeCSEQ}");
            Console.WriteLine();

            DateTime beforeCPAR = DateTime.Now;
            ClassicParallel cPAR = new ClassicParallel(poly1, poly2);
            var cPARResult = cPAR.Execute();
            DateTime afterCPAR = DateTime.Now;
            Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.INFO, $"ELAPSED TIME FOR CLASSIC PARALLEL: {afterCPAR - beforeCPAR}");
            Console.WriteLine();

            DateTime beforeKSEQ = DateTime.Now;
            KaratsubaSequential kSEQ = new KaratsubaSequential(poly1, poly2);
            var kSEQResult = kSEQ.Execute();
            DateTime afterKSEQ = DateTime.Now;
            Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.INFO, $"ELAPSED TIME FOR KARATSUBA SEQUENTIAL: {afterKSEQ - beforeKSEQ}");
            Console.WriteLine();

            DateTime beforeKPAR = DateTime.Now;
            KaratsubaParallel kPAR = new KaratsubaParallel(poly1, poly2);
            var kPARResult = kPAR.Execute();
            DateTime afterKPAR = DateTime.Now;
            Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.INFO, $"ELAPSED TIME FOR KARATSUBA PARALLEL: {afterKPAR - beforeKPAR}");
            Console.WriteLine();

            Debug.Assert(cSEQResult.SequenceEqual(cPARResult));
            Debug.Assert(cSEQResult.SequenceEqual(kSEQResult));
            Debug.Assert(cSEQResult.SequenceEqual(kPARResult));

            Debug.Assert(cPARResult.SequenceEqual(kSEQResult));
            Debug.Assert(cPARResult.SequenceEqual(kPARResult));

            Debug.Assert(kSEQResult.SequenceEqual(kPARResult));
            Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.SUCCESS, $"SANITY CHECK PASSED!");
        }
    }
}
