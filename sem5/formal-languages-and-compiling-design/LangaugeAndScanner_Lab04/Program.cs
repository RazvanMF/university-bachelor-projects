using System.Collections;
using System.Text.RegularExpressions;
using LangaugeAndScanner_Lab04;

namespace LanguageAndScanner_Lab04
{
    internal class Program
    {
        static void Main(string[] args)
        {
            SelfImplementedSymbolTable selfImplementedSymbolTable = new SelfImplementedSymbolTable();
            FiniteAutomata fa = new FiniteAutomata();

            List<Tuple<string, Tuple<int, int>>> programInternalForm = new List<Tuple<string, Tuple<int, int>>>();
            List<string> tokens = new List<string>();


            if (args.Length != 2)
            {
                Console.WriteLine("[>_<] USAGE: .\\LanguageAndScanner_Lab04.exe tokens.in <name>.expl");
                return;
            }

            if (args[0] == "tokens.in")
            {
                FileStream fd = File.Open(args[0], FileMode.Open, FileAccess.Read);
                StreamReader sr = new StreamReader(fd);
                string tokenInput = sr.ReadToEnd();
                tokens = tokenInput.Split("\r\n").ToList();
                tokens.ForEach(token => token = token.Trim());
                sr.Close();
            }

            FileStream fdProgram = File.Open(args[1], FileMode.Open, FileAccess.Read);
            StreamReader srProgram = new StreamReader(fdProgram);
            string unalteredProgram = srProgram.ReadToEnd();
            string programInput = String.Join("", unalteredProgram.Split("\r\n").Where(line => line.Length > 0 && line.Trim()[0] != '!').Select(e => e = e.Trim().Replace(" ", "")));
            srProgram.Close();

            bool matched;
            while (programInput.Length > 0)
            {
                matched = false;
                foreach (string token in tokens)
                {
                    Regex regex = new Regex("^" + Regex.Escape(token));
                    Match match = regex.Match(programInput);
                    if (match.Success && token != "$" && token != "#")
                    {
                        // not a variable, add it to pIF
                        programInternalForm.Add(new(match.ToString(), new(-1, -1)));
                        programInput = regex.Replace(programInput, "");

                        Console.ForegroundColor = ConsoleColor.Green;
                        Console.WriteLine($"[^o^] MATCHED TOKEN {token}");
                        Console.ForegroundColor = ConsoleColor.Gray;

                        matched = true;
                        break;
                    }
                    else if (match.Success && token == "$")
                    {
                        string result = fa.CheckForAcceptance(programInput);
                        if (result != "")
                        {
                            matched = true;
                            Console.ForegroundColor = ConsoleColor.Green;
                            Console.WriteLine($"[^o^] MATCHED IDENTIFIER {result}");
                            Console.ForegroundColor = ConsoleColor.Gray;

                            Regex replacer = new Regex($"^{Regex.Escape(result)}");
                            programInput = replacer.Replace(programInput, "");

                            Tuple<int, int> index;
                            if (selfImplementedSymbolTable.Retrieve(result, '$') == null)
                            {
                                index = selfImplementedSymbolTable.Insert(result, '$');

                            }
                            else
                            {
                                index = selfImplementedSymbolTable.Retrieve(result, '$')!;
                            }
                            programInternalForm.Add(new("identifier", index));
                        }
                    }
                    else if (match.Success && token == "#")
                    {
                        string result = fa.CheckForAcceptance(programInput);
                        if (result != "")
                        {
                            matched = true;
                            Console.ForegroundColor = ConsoleColor.Green;
                            Console.WriteLine($"[^o^] MATCHED CONSTANT {result}");
                            Console.ForegroundColor = ConsoleColor.Gray;

                            Regex replacer = new Regex($"^{result}");
                            programInput = replacer.Replace(programInput, "");

                            Tuple<int, int> index;
                            if (selfImplementedSymbolTable.Retrieve(result, '#') == null)
                            {
                                index = selfImplementedSymbolTable.Insert(result, '#');

                            }
                            else
                            {
                                index = selfImplementedSymbolTable.Retrieve(result, '#')!;
                            }
                            programInternalForm.Add(new("constant", index));
                        }
                        break;
                    }
                }
                if (!matched)
                {
                    Console.ForegroundColor = ConsoleColor.Red;
                    Console.WriteLine($"[x_x] LEXICAL ERROR");

                    int closestToken = int.MaxValue;
                    string afterError = "";
                    foreach (string token in tokens)
                    {
                        int result = programInput.Substring(1).IndexOf(token);
                        if (result != -1)
                        {
                            closestToken = Math.Min(result, closestToken);
                            if (result == closestToken)
                                afterError = token;
                        }
                    }
                    string erroneousToken = programInput.Substring(0, closestToken + 1);
                    int noLines = 0;
                    try
                    {
                        noLines = unalteredProgram.Substring(0, unalteredProgram.LastIndexOf(erroneousToken)).Count(x => x == '\n');
                    }
                    catch (Exception e)
                    {
                        noLines = 0;
                    }
                    Console.WriteLine($"[x_x] THE FOLLOWING INCORRECT TOKEN WAS INCORRECT: {erroneousToken} - FOUND AT LINE {noLines + 1}");

                    Console.ForegroundColor = ConsoleColor.Gray;
                    return;
                }

            }

            Console.WriteLine();
            Console.ForegroundColor = ConsoleColor.Green;
            Console.WriteLine($"[^o^] PROGRAM IS LEXICALLY CORRECT");
            Console.ForegroundColor = ConsoleColor.Gray;
            Console.WriteLine();
            Console.WriteLine($"['_'] RESULTS:");
            Console.WriteLine(String.Join("", Enumerable.Repeat(new List<string> { "=" }, 15).SelectMany(x => x).ToList()) + "PROGRAM INTERNAL FORM" + String.Join("", Enumerable.Repeat(new List<string> { "=" }, 15).SelectMany(x => x).ToList()));
            StreamWriter swPIF = new StreamWriter(File.Open("PIF.out", FileMode.Create, FileAccess.Write));
            programInternalForm.ForEach(element => { Console.WriteLine(element.Item1 + " - " + element.Item2); swPIF.WriteLine(element.Item1 + " - " + element.Item2); });
            swPIF.Close();

            Console.WriteLine();
            Console.WriteLine(String.Join("", Enumerable.Repeat(new List<string> { "=" }, 15).SelectMany(x => x).ToList()) + "VARIABLE SYMBOL TABLE" + String.Join("", Enumerable.Repeat(new List<string> { "=" }, 15).SelectMany(x => x).ToList()));
            StreamWriter swSTvar = new StreamWriter(File.Open("STvar.out", FileMode.Create, FileAccess.Write));
            foreach (var item in selfImplementedSymbolTable.GetVariableNet())
            {
                Console.WriteLine(item);
                swSTvar.WriteLine(item);
            }
            swSTvar.Close();

            Console.WriteLine();
            Console.WriteLine(String.Join("", Enumerable.Repeat(new List<string> { "=" }, 15).SelectMany(x => x).ToList()) + "CONSTANT SYMBOL TABLE" + String.Join("", Enumerable.Repeat(new List<string> { "=" }, 15).SelectMany(x => x).ToList()));
            StreamWriter swSTconst = new StreamWriter(File.Open("STconst.out", FileMode.Create, FileAccess.Write));
            foreach (var item in selfImplementedSymbolTable.GetConstantNet())
            {
                Console.WriteLine(item);
                swSTconst.WriteLine(item);
            }
            swSTconst.Close();

        }
    }
}
