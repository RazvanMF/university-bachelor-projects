using System;
using System.Collections.Generic;
using System.Linq;
using System.Numerics;
using System.Text;
using System.Threading.Tasks;

namespace LanguageAndScanner_Lab04
{
    internal class SelfImplementedSymbolTable
    {
        static int buckets = 1024;
        static int primeFactor = 79;

        Dictionary<int, List<object>> variablenet = new Dictionary<int, List<object>>();
        Dictionary<int, List<object>> constantnet = new Dictionary<int, List<object>>();

        public List<string> GetVariableNet()
        {
            List<string> list = new List<string>();
            foreach (int key in variablenet.Keys)
            {
                for (int i = 0; i < variablenet[key].Count; i++)
                {
                    list.Add($"{variablenet[key][i]} -> ({key}, {i})");
                }
            }
            return list;
        }

        public List<string> GetConstantNet()
        {
            List<string> list = new List<string>();
            foreach (int key in constantnet.Keys)
            {
                for (int i = 0; i < constantnet[key].Count; i++)
                {
                    list.Add($"{constantnet[key][i]} -> ({key}, {i})");
                }
            }
            return list;
        }

        public Tuple<int, int> Insert(object obj, char token)
        {
            int position = HashFunction(obj);
            int index = -1;
            if (token == '$')
            {
                if (!variablenet.ContainsKey(position))
                    variablenet[position] = new List<object>();
                if (Retrieve(obj, token) == null)
                    variablenet[position].Add(obj);
                index = variablenet[position].Count - 1;
            }
            else
            {
                if (!constantnet.ContainsKey(position))
                    constantnet[position] = new List<object>();
                if (Retrieve(obj, token) == null)
                    constantnet[position].Add(obj);
                index = constantnet[position].Count - 1;
            }

            return Tuple.Create(position, index);
        }

        public Tuple<int, int>? Retrieve(object obj, char token)
        {
            int position = HashFunction(obj);
            int index = -1;
            if (token == '$')
            {
                if (variablenet.ContainsKey(position))
                {
                    for (int i = 0; i < variablenet[position].Count; i++)
                    {
                        if (obj is int && variablenet[position][i] is int && (int)obj == (int)variablenet[position][i])
                        {
                            index = i; break;
                        }
                        if (obj is string && variablenet[position][i] is string && (string)obj == (string)variablenet[position][i])
                        {
                            index = i; break;
                        }
                    }
                }
            }
            else
            {
                if (constantnet.ContainsKey(position))
                {
                    for (int i = 0; i < constantnet[position].Count; i++)
                    {
                        if (obj is int && constantnet[position][i] is int && (int)obj == (int)constantnet[position][i])
                        {
                            index = i; break;
                        }
                        if (obj is string && constantnet[position][i] is string && (string)obj == (string)constantnet[position][i])
                        {
                            index = i; break;
                        }
                    }
                }
            }
            return index == -1 ? null : Tuple.Create(position, index);
        }

        private int ComputePrimeModulo(int primeFactor, int power, int modulo)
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

        private int HashFunction(object obj)
        {
            if (obj is int)
            {
                int objNum = (int)obj, power = 0;
                int result = 0;
                while (objNum > 0)
                {
                    result += ((objNum % 10) * ComputePrimeModulo(primeFactor, power, buckets)) % buckets;
                    result %= buckets;
                    power++;
                    objNum /= 10;
                }
                return result % buckets;
            }
            if (obj is string)
            {
                string objNum = (string)obj;
                int power = 0, result = 0;
                foreach(char letter in objNum)
                {
                    result += ((int)letter * ComputePrimeModulo(primeFactor, power, buckets)) % buckets;
                    result %= buckets;
                    power++;
                }
                return result % buckets;
            }

            return Math.Abs(obj.GetHashCode()) % buckets; 
        }
    }
}
