using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using static System.Runtime.InteropServices.JavaScript.JSType;

namespace LangaugeAndScanner_Lab04
{
    internal class FiniteAutomata
    {
        const string INFO = "['_']";
        const string SUCCESS = "[^o^]";
        const string WARNING = "[ToT]";
        const string ERROR = "[X_X]";

        public HashSet<char> alphabet = new HashSet<char>();
        public HashSet<string> allStates = new HashSet<string>();
        public string initialState = "";
        public HashSet<string> finalStates = new HashSet<string>();
        public Dictionary<string, List<Tuple<string, string>>> routes = new Dictionary<string, List<Tuple<string, string>>>();

        public FiniteAutomata()
        {
            ReadFromFile();
            if (!CheckIfDeterministic())
                throw new Exception("[X_X] CAN'T PERFORM MATCHING ON A NON-DFA");
        }

        private bool CheckIfDeterministic()
        {
            // check if we have AT LEAST one final state.
            if (finalStates.Count == 0)
                return false;

            // "If the machine has more than one option for a computation on a single input then it is non deterministic."
            foreach (var key in routes.Keys)
            {
                List<HashSet<char>> transitions = new List<HashSet<char>>();
                foreach (var combo in routes[key])
                {
                    transitions.Add(combo.Item2.ToCharArray().ToHashSet());
                }

                for (int i = 0; i < transitions.Count; i++)
                {
                    for (int j = 0; j < transitions.Count; j++)
                    {
                        if (i == j)
                            continue;

                        if (transitions[i].Intersect(transitions[j]).Count() != 0)
                        {
                            return false;
                        }
                    }
                }
            }

            return true;

        }

        private void ReadFromFile()
        {
            StreamReader sr = new StreamReader(File.Open("fa.in", FileMode.Open, FileAccess.Read));
            while (!sr.EndOfStream)
            {
                string line = sr.ReadLine();
                switch (line[0])
                {
                    case 'Σ':
                        alphabet = line.Substring(2).Trim().ToCharArray().ToHashSet();
                        break;
                    case 'Q':
                        allStates = line.Substring(2).Trim().Split(',').ToHashSet();
                        break;
                    case 'q':
                        initialState = line.Substring(2).Trim();
                        break;
                    case 'F':
                        finalStates = line.Substring(2).Trim().Split(",").ToHashSet();
                        break;
                    case 'δ':
                        List<string> transitions = line.Substring(2).Trim().Split("|").ToList();
                        foreach (string transition in transitions)
                        {
                            List<string> elements = transition.Split(":").ToList();
                            if (!routes.ContainsKey(elements[0]))
                                routes[elements[0]] = new List<Tuple<string, string>>();
                            routes[elements[0]].Add(new Tuple<string, string>(elements[1], elements[2]));
                        }
                        break;
                }
            }
            sr.Close();
        }

        public string CheckForAcceptance(string sequence)
        {
            string cursor = initialState;
            StringBuilder builder = new StringBuilder("");
            int position = 0;
            foreach (char literal in sequence)
            {
                bool hasMatched = false;
                if (finalStates.Contains(cursor))
                    break;
                foreach (Tuple<string, string> direction in routes[cursor])
                {
                    if (direction.Item2.Contains(literal))
                    {
                        cursor = direction.Item1;
                        if (!finalStates.Contains(cursor))
                            builder.Append(literal);
                        hasMatched = true;
                    }
                }
                if (!hasMatched && position != sequence.Length)
                {
                    //Console.ForegroundColor = ConsoleColor.Red;
                    //Console.WriteLine(ERROR + $" AUTOMATA HAS REJECTED THE SEQUENCE ({sequence})");
                    //Console.ForegroundColor = ConsoleColor.Gray;
                    return "";
                }
                position++;
            }

            if (!finalStates.Contains(cursor))
                foreach (Tuple<string, string> direction in routes[cursor])
                {
                    if (finalStates.Contains(direction.Item1) && direction.Item2.Contains('ε'))
                    {
                        cursor = direction.Item1;
                        break;
                    }
                }

            if (finalStates.Contains(cursor))
            {
                //Console.ForegroundColor = ConsoleColor.Green;
                //Console.WriteLine(SUCCESS + $" AUTOMATA HAS ACCEPTED THE SEQUENCE ({sequence})");
                //Console.ForegroundColor = ConsoleColor.Gray;
            }
            else
            {
                //Console.ForegroundColor = ConsoleColor.Red;
                //Console.WriteLine(ERROR + $" AUTOMATA HAS REJECTED THE SEQUENCE ({sequence})");
                //Console.ForegroundColor = ConsoleColor.Gray;
            }

            //Console.WriteLine(INFO + $" AUTOMATA HAS BUILT ({builder.ToString()})");
            return builder.ToString();
        }

    }
}
