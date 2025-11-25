using System.Collections;
using System.Text.RegularExpressions;

namespace scanner
{
    internal class Program
    {
        static void Main(string[] args)
        {
            Hashtable symbolTable = new Hashtable();
            List<Tuple<string, int>> programInternalForm = new List<Tuple<string, int>>();
            List<string> tokens = new List<string>();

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
            string programInput = String.Join(" ", srProgram.ReadToEnd().Split("\r\n").Where(line => line.Length > 0 && line.Trim()[0] != '!'));
            List<string> contingentParts = programInput.Split(" ").Where(tkn => tkn.Length > 0).ToList();
            contingentParts.ForEach(token => 
            {
                foreach(string piece in tokens)
                {
                    var bigregex = new Regex(Regex.Escape(piece));
                    var match = bigregex.Match(token);
                    if (match.Success)
                    {
                        Console.WriteLine(match);
                        if (piece != "$")
                        {
                            programInternalForm.Add(new Tuple<string, int>(piece, 0));
                            var regex = new Regex(Regex.Escape(piece));
                            var newText = regex.Replace(token, "", 1);
                            token = newText;
                        }
                        else
                        {
                            var variableRegex = new Regex("\\$([^\\s,;\\(\\)\\[\\]\\{\\}]+)");
                            var variableMatch = variableRegex.Match(token);
                            programInternalForm.Add(new Tuple<string, int>(variableMatch.ToString(), int.MaxValue));

                            var newText = variableRegex.Replace(token, "", 1);
                            token = newText;
                        }
                    }
                }
                Console.WriteLine();
            });
            Console.WriteLine("===================================================");
            programInternalForm.ForEach(element => Console.WriteLine(element.Item1 + " - " + element.Item2));
        }
    }
}
