#define classic
//#define explicitmatrices
#define kthmethod
using System.Security.Cryptography;

namespace Lab03UnderCS
{
    internal class State
    {
        public List<Tuple<int, int>> positions;
        public List<List<int>> matrix1Elements;
        public List<List<int>> matrix2Elements;

        public State()
        {
            this.positions = new();
            this.matrix1Elements = new();
            this.matrix2Elements = new();
        }

        public State(List<Tuple<int, int>> positions, List<List<int>> matrix1Elements, List<List<int>> matrix2Elements)
        {
            this.positions = positions;
            this.matrix1Elements = matrix1Elements;
            this.matrix2Elements = matrix2Elements;
        }
    }

    internal class Program
    {
        static int matrix1Rows, matrix1Cols,
            matrix2Rows, matrix2Cols;
        static int[,] matrix1;
        static int[,] matrix2;
        static volatile int[,] resultingMatrix;
        static List<List<int>> matrix1Split = new List<List<int>>(), matrix2Split = new List<List<int>>();

        static void GenerateMatrix()
        {
            const int MATRIX1ROWS = 4096;
            const int MATRIX1COLS = 1024;
            const int MATRIX2ROWS = 1024;
            const int MATRIX2COLS = 4096;

            matrix1 = new int[MATRIX1ROWS, MATRIX1COLS];
            for (int i = 0; i < MATRIX1ROWS; i++)
                for (int j = 0; j < MATRIX1COLS; j++)
                    matrix1[i, j] = RandomNumberGenerator.GetInt32(-32, 32);

            matrix2 = new int[MATRIX2ROWS, MATRIX2COLS];
            for (int i = 0; i < MATRIX2ROWS; i++)
                for (int j = 0; j < MATRIX2COLS; j++)
                    matrix2[i, j] = RandomNumberGenerator.GetInt32(-32, 32);

            matrix1Rows = MATRIX1ROWS; matrix1Cols = MATRIX1COLS; matrix2Rows = MATRIX2ROWS; matrix2Cols = MATRIX2COLS;
        }

        static void ReadMatrix()
        {
            StreamReader fd = new StreamReader(File.Open("input.in", FileMode.Open, FileAccess.Read));
            int noMatrices = int.Parse(fd.ReadLine()!);
            if (noMatrices != 2)
            {
                Console.ForegroundColor = ConsoleColor.Red;
                Console.WriteLine("[X_X] INPUT ERROR.");
                Console.ForegroundColor = ConsoleColor.Gray;
                throw new Exception("[X_X] INPUT ERROR - NUMBER OF MATRICES EXPECTED TO BE 2");
            }

            for (int matrixIndex = 0; matrixIndex < 2; matrixIndex++)
            {
                List<int> sizes = fd.ReadLine()!.Split(" ").Select(e => int.Parse(e)).ToList();
                if (matrixIndex == 0)
                {
                    matrix1Rows = sizes[0]; matrix1Cols = sizes[1];
                    matrix1 = new int[matrix1Rows, matrix1Cols];
                }
                else
                {
                    matrix2Rows = sizes[0]; matrix2Cols = sizes[1];
                    matrix2 = new int[matrix2Rows, matrix2Cols];
                }

                for (int i = 0; i < sizes[0]; i++)
                {
                    List<int> rowNumbers = fd.ReadLine().Trim()!.Split(" ").Select(e => int.Parse(e.Trim())).ToList();
                    for (int j = 0; j < sizes[1]; j++)
                    {
                        if (matrixIndex == 0)
                            matrix1[i, j] = rowNumbers[j];
                        else
                            matrix2[i, j] = rowNumbers[j];
                    }
                }
            }
        }

        static void ProcessInput()
        {
            for (int i = 0; i < matrix1Rows; i++)
            {
                List<int> currentRow = new List<int>();
                for (int j = 0; j < matrix1Cols; j++)
                    currentRow.Add(matrix1[i, j]);
                matrix1Split.Add(currentRow);
            }

            for (int j = 0; j < matrix2Cols; j++)
            {
                List<int> currentColumn = new List<int>();
                for (int i = 0; i < matrix2Rows; i++)
                    currentColumn.Add(matrix2[i, j]);
                matrix2Split.Add(currentColumn);
            }

            if (matrix1Cols != matrix2Rows)
            {
                Console.ForegroundColor = ConsoleColor.Red;
                Console.WriteLine("[X_X] MATRICES SIZES MISMATCH.");
                Console.ForegroundColor = ConsoleColor.Gray;
                throw new Exception("[X_X] MATRICES SIZES MISMATCH - MATRIX 1 NR. COLS != MATRIX 2 NR. ROWS");
            }

            resultingMatrix = new int[matrix1Rows, matrix2Cols];
        }

        static List<State> PrepareState(int threadNumber)
        {
            int totalNoOperations = matrix1Rows * matrix2Cols;
            int[] numberOfOperations = new int[threadNumber];
            int whole = totalNoOperations / threadNumber, remainder = totalNoOperations % threadNumber, position = 0;
            Array.Fill(numberOfOperations, whole);
            while (remainder > 0)
            {
                numberOfOperations[position] += 1;
                remainder--;
                position++;
                position %= threadNumber;
            }

            Tuple<int, int> cursor = new(0, 0);
            List<State> states = new List<State>(threadNumber);

#if !kthmethod
            for (int workerIndex = 0; workerIndex < threadNumber; workerIndex++)
            {
                states.Add(new State());
                for (int operationIndex = 0; operationIndex < numberOfOperations[workerIndex]; operationIndex++)
                {
                    states[workerIndex].positions.Add(cursor);
                    states[workerIndex].matrix1Elements.Add(matrix1Split[cursor.Item1]);
                    states[workerIndex].matrix2Elements.Add(matrix2Split[cursor.Item2]);

#if rowmethod
                        cursor = new(cursor.Item1, cursor.Item2 + 1);
                        if (cursor.Item2 >= matrix2Cols)
                            cursor = new(cursor.Item1 + 1, 0);
#elif columnmethod
                        cursor = new(cursor.Item1 + 1, cursor.Item2);
                        if (cursor.Item1 >= matrix1Rows)
                            cursor = new(0, cursor.Item2 + 1);
#endif
                }
            }
#else
            for (int workerIndex = 0; workerIndex < threadNumber; workerIndex++)
            {
                states.Add(new State());
                int row = 0, column = workerIndex;
                if (column >= matrix2Cols)
                {
                    row++; column %= matrix2Cols;
                }
                cursor = new(row, column);
                for (int operationIndex = 0; operationIndex < numberOfOperations[workerIndex]; operationIndex++)
                {
                    states[workerIndex].positions.Add(cursor);
                    states[workerIndex].matrix1Elements.Add(matrix1Split[cursor.Item1]);
                    states[workerIndex].matrix2Elements.Add(matrix2Split[cursor.Item2]);

                    column += threadNumber;
                    if (column >= matrix2Cols)
                    {
                        row++; column %= matrix2Cols;
                    }
                    cursor = new(row, column);
                }
            }
#endif

            return states;
        }

        static void SingleUnitOperation(Tuple<int, int> position, List<int> matrix1Elements, List<int> matrix2Elements)
        {
            int result = 0;
            string computation = "";
            for (int i = 0; i < matrix1Cols; i++)
            {
                if (matrix1Rows * matrix2Cols <= 1024)
                    computation = computation + (matrix1Elements[i]) + " * " + (matrix2Elements[i]) + ((i + 1 == matrix1Cols) ? "" : " + ");
                result += matrix1Elements[i] * matrix2Elements[i];
            }
            resultingMatrix[position.Item1, position.Item2] = result;
            if (matrix1Rows * matrix2Cols <= 1024)
                Console.WriteLine($"['_'] MODIFIED ({position.Item1}, {position.Item2}) TO {result}\n\t{computation} = {result}");
        }

        static void ThreadOperation(State state, CountdownEvent? countdownEvent = null)
        {
            //Console.WriteLine("['_'] OPERATION IN HERE.");
            for (int i = 0; i < state.matrix1Elements.Count; i++)
            {
                SingleUnitOperation(state.positions[i], state.matrix1Elements[i], state.matrix2Elements[i]);
            }
            if (countdownEvent != null)
                countdownEvent.Signal();
        }

        static void Main(string[] args)
        {
            DateTime matrixGenerationStart = DateTime.Now;
#if explicitmatrices
                ReadMatrix();
#else
                GenerateMatrix();
#endif

            ProcessInput();
            DateTime matrixGenerationEnd = DateTime.Now;
            Console.WriteLine($"['_'] MATRICES PREPARED IN {matrixGenerationEnd - matrixGenerationStart}");

            int threadNumber = 4;
            DateTime statePrepareStart = DateTime.Now;
            List<State> states = PrepareState(threadNumber);
            DateTime statePrepareEnd = DateTime.Now;
            Console.WriteLine($"['_'] STATES PREPARED IN {statePrepareEnd - statePrepareStart}");

            DateTime startTime = DateTime.Now;
#if classic
                List<Thread> threads = new List<Thread>();
                foreach (State state in states)
                {
                    Thread thread = new Thread(_ => ThreadOperation(state));
                    threads.Add(thread);
                    thread.Start();
                }

                foreach (Thread thread in threads)
                    thread.Join();
#else
                CountdownEvent countdownEvent = new CountdownEvent(threadNumber);
                foreach(State state in states)
                {
                    ThreadPool.QueueUserWorkItem(_ => ThreadOperation(state, countdownEvent));
                }
                countdownEvent.Wait();
#endif
            DateTime endTime = DateTime.Now;

            //there's also the "Parallel.Invoke() method, which might work here"
            if (matrix1Rows * matrix2Cols <= 1024)
                for (int i = 0; i < matrix1Rows; i++)
                {
                    for (int j = 0; j < matrix2Cols; j++)
                    {
                        Console.Write($"\t{resultingMatrix[i, j]}");
                    }
                    Console.WriteLine();
                }

            DateTime final = DateTime.Now;
            Console.WriteLine($"['_'] THREADING OPERATION ELAPSED TIME: {endTime - startTime}");
            Console.WriteLine($"\n['_'] TOTAL ELAPSED TIME: {final - matrixGenerationStart}");
        }
    }
}
