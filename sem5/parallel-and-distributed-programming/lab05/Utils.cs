using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace lab05
{
    static internal class Utils
    {
        static object writeMutex = new object();
        public enum OPERATION_STATUS
        {
            SUCCESS,
            WARNING,
            INFO,
            ERROR,
            CRITICAL
        }

        private static Dictionary<OPERATION_STATUS, Tuple<string, ConsoleColor>> styling = new Dictionary<OPERATION_STATUS, Tuple<string, ConsoleColor>>() { 
            { OPERATION_STATUS.SUCCESS, new Tuple<string, ConsoleColor>("[^o^]", ConsoleColor.Green) },
            { OPERATION_STATUS.WARNING, new Tuple<string, ConsoleColor>("[T_T]", ConsoleColor.DarkYellow) },
            { OPERATION_STATUS.INFO, new Tuple<string, ConsoleColor>("['_']", ConsoleColor.Gray) },
            { OPERATION_STATUS.ERROR, new Tuple<string, ConsoleColor>("[x_x]", ConsoleColor.Red) },
            { OPERATION_STATUS.CRITICAL, new Tuple<string, ConsoleColor>("[...]", ConsoleColor.DarkRed) }
        };

        static public void WriteLineKaomojiParameterized(OPERATION_STATUS status, string message)
        {
            lock(writeMutex)
            {
                Console.ForegroundColor = styling[status].Item2;
                Console.WriteLine(styling[status].Item1 + " " + message);
                Console.ForegroundColor = ConsoleColor.Gray;
            }
        }

        static public string GetStringPolynomial(List<int> poly)
        {
            StringBuilder sb = new StringBuilder();
            int index = poly.Count - 1;
            foreach (int pol in poly.Reverse<int>())
            {
                if (index > 1)
                    sb.Append($"{pol}x^{index}");
                else if (index == 1)
                    sb.Append($"{pol}x");
                else
                    sb.Append($"{pol}");

                if (index > 0)
                    sb.Append(" + ");

                index--;
            }
            return sb.ToString();
        }
    }
}
