using System.Text;

namespace Lab04FiniteAutomata
{
    

    internal class Program
    {
        const string INFO = "['_']";
        const string SUCCESS = "[^o^]";
        const string WARNING = "[ToT]";
        const string ERROR = "[X_X]";

        static HashSet<char> alphabet = new HashSet<char>();
        static HashSet<string> allStates = new HashSet<string>();
        static string initialState = "";
        static HashSet<string> finalStates = new HashSet<string>();

        static Dictionary<string, List<Tuple<string, string>>> routes = new Dictionary<string, List<Tuple<string, string>>>();
        static void Main(string[] args)
        {
            ReadFromFile();
            while (true) 
            {
                DisplayMenu();
                AwaitAndComputeCommand();

                Console.WriteLine("\nPress any key to continue . . .");
                Console.ReadKey();
                Console.Clear();
            }
        }

        static void ReadFromFile()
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

        static void DisplayMenu()
        {
            Console.WriteLine("------------ MENU ------------");
            Console.WriteLine("1. Display Alphabet");
            Console.WriteLine("2. Display States");
            Console.WriteLine("3. Display Initial State");
            Console.WriteLine("4. Display Final State");
            Console.WriteLine("5. Display Transitions");
            Console.WriteLine("6. Test Automata against hardcoded input");
            Console.WriteLine("7. Test Automata against given input");
            Console.WriteLine("8. Test Automata against symbol table output");
            Console.WriteLine("0. Exit the Application");
            Console.WriteLine("------------------------------");
            Console.Write(">>> ");
        }

        static void AwaitAndComputeCommand()
        {
            int option = 0;
            int.TryParse(Console.ReadLine(), out option);
            switch (option)
            {
                case 1:
                    Console.WriteLine(INFO + " ALPHABET:");
                    Console.Write("| ");
                    foreach (char key in alphabet)
                        Console.Write(key + " | ");
                    Console.WriteLine("\n");
                    break;
                case 2:
                    Console.WriteLine(INFO + " ALL STATES:");
                    Console.Write("| ");
                    foreach (string key in allStates)
                        Console.Write(key + " | ");
                    Console.WriteLine("\n");
                    break;
                case 3:
                    Console.WriteLine(INFO + " INITIAL STATE:");
                    Console.WriteLine(initialState);
                    Console.WriteLine("\n");
                    break;
                case 4:
                    Console.WriteLine(INFO + " FINAL STATES");
                    Console.Write("| ");
                    foreach (string key in finalStates)
                        Console.Write(key + " | ");
                    Console.WriteLine("\n");
                    break;
                case 5:
                    Console.WriteLine(INFO + " TRANSITIONS");
                    foreach (string key in routes.Keys)
                    {
                        Console.WriteLine($"{key} -> [");
                        foreach (Tuple<string, string> route in routes[key])
                            Console.WriteLine($"\t{route.Item1} via {route.Item2}");
                        Console.WriteLine($"]\n");
                    }
                    break;
                case 6:
                    TestAutomata();
                    break;
                case 7:
                    TakeUserInput();
                    break;
                case 8:
                    CheckAgainstSymbolTables();
                    break;
                case 666:
                    GroundworkForBigFile();
                    break;
                case 0:
                    Environment.Exit(0);
                    break;
            }
        }

        static void CheckForAcceptance(string sequence)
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
                    Console.ForegroundColor = ConsoleColor.Red;
                    Console.WriteLine(ERROR + $" AUTOMATA HAS REJECTED THE SEQUENCE ({sequence})");
                    Console.ForegroundColor = ConsoleColor.Gray;
                    return;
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
                Console.ForegroundColor = ConsoleColor.Green;
                Console.WriteLine(SUCCESS + $" AUTOMATA HAS ACCEPTED THE SEQUENCE ({sequence})");
                Console.ForegroundColor = ConsoleColor.Gray;
            }
            else
            {
                Console.ForegroundColor = ConsoleColor.Red;
                Console.WriteLine(ERROR + $" AUTOMATA HAS REJECTED THE SEQUENCE ({sequence})");
                Console.ForegroundColor = ConsoleColor.Gray;
            }

            Console.WriteLine(INFO + $" AUTOMATA HAS BUILT ({builder.ToString()})");
        }

        static void TestAutomata()
        {
            string validIdentifier = "$abcd1234",
                validNumericConstant = "#12781",
                validStringLiteral = "#\"ana are mere\"",
                invalidIdentifier1 = "@abecedar",
                invalidIdentifier2 = "$1stVariable",
                invalidNumericConstant = "#-1a0";

            CheckForAcceptance(validIdentifier);
            CheckForAcceptance(validNumericConstant);
            CheckForAcceptance(validStringLiteral);
            CheckForAcceptance(invalidIdentifier1);
            CheckForAcceptance(invalidIdentifier2);
            CheckForAcceptance(invalidNumericConstant);
        }

        static void TakeUserInput()
        {
            Console.Write(">>> ");
            string input = Console.ReadLine();
            CheckForAcceptance(input);
        }

        static void CheckAgainstSymbolTables()
        {
            Console.WriteLine("IDENTIFIERS:");
            StreamReader sr = new StreamReader(File.Open("STvar.out", FileMode.Open, FileAccess.Read));
            while (!sr.EndOfStream)
            {
                string line = sr.ReadLine();
                string token = line.Split("->")[0].Trim();
                CheckForAcceptance(token);
            }
            sr.Close();
            Console.WriteLine();

            Console.WriteLine("CONSTANTS:");
            sr = new StreamReader(File.Open("STconst.out", FileMode.Open, FileAccess.Read));
            while (!sr.EndOfStream)
            {
                string line = sr.ReadLine();
                string token = line.Split("->")[0].Trim();
                CheckForAcceptance(token);
            }
            sr.Close();
            Console.WriteLine();
        }

        static void GroundworkForBigFile()
        {
            FileStream fdProgram = File.Open("p2.expl", FileMode.Open, FileAccess.Read);
            StreamReader srProgram = new StreamReader(fdProgram);
            string unalteredProgram = srProgram.ReadToEnd();

            int position = 0;
            foreach (char letter in unalteredProgram) {
                position++;
                if (letter != '$' && letter != '#')
                {
                    continue;
                }

                CheckForAcceptance(unalteredProgram.Substring(position - 1));
            }
        }
    }
}
