// #define viaBlockingCollection
using System.Collections.Concurrent;
using System.Security.Cryptography;

namespace Lab02UnderCS
{
    internal class Program
    {
        const int SIZE = 8192 * 128;
        //const int SIZE = 8192 / 8;
        static List<int> vector1 = new List<int>();
        static List<int> vector2 = new List<int>();
        static long linearcombination = 0;
        static int processed = 0;

        static void Seed()
        {
            for (int i = 0; i < SIZE; i++)
            {
                vector1.Add(RandomNumberGenerator.GetInt32(-32, 33));
                vector2.Add(RandomNumberGenerator.GetInt32(-32, 33));
            }
            //vector1 = new List<int> { 1, 2, 3, 4, 5 };
            //vector2 = new List<int> { 5, 4, 3, 2, 1 };
        }

#if viaBlockingCollection
        static BlockingCollection<int> members = new BlockingCollection<int>(SIZE);  // from the ProducerConsumer C# implementation
        static Mutex writeMutex = new Mutex();
        static void Producer()
        {
            for (int i = 0; i < SIZE; i++)
            {
                members.Add(vector1[i] * vector2[i]);
                if (SIZE <= 1024)
                {
                    writeMutex.WaitOne();
                    Console.WriteLine($"['_'] FROM PRODUCER: FACTOR 1 is {vector1[i]}");
                    Console.WriteLine($"['_'] FROM PRODUCER: FACTOR 2 is {vector2[i]}");
                    Console.WriteLine($"['_'] FROM PRODUCER: RESULT IS {vector1[i] * vector2[i]}");
                    Console.WriteLine();
                    writeMutex.ReleaseMutex();
                }
            }
            members.CompleteAdding();
        }

        static void Consumer()
        {
            while (!members.IsCompleted)
            {
                if (members.Count > 0)
                {
                    int number = members.Take();
                    linearcombination += number;
                    processed++;

                    if (SIZE <= 1024)
                    {
                        writeMutex.WaitOne();
                        Console.WriteLine($"['_'] FROM CONSUMER: TAKEN MEMBER IS {number}");
                        Console.WriteLine($"['_'] FROM CONSUMER: CURRENT RESULT IS {linearcombination}");
                        Console.WriteLine();
                        writeMutex.ReleaseMutex();
                    }
                }
            }
        }
#else
        static volatile Queue<int> members = new Queue<int>(SIZE);

        static Mutex writeMutex = new Mutex();
        static void Producer()
        {
            for (int i = 0; i < SIZE; i++)
            {
                lock(members)
                {
                    members.Enqueue(vector1[i] * vector2[i]);
                    //conditional.Set();
                    Monitor.Pulse(members);  // IF WE HAVE MULTIPLE CONSUMERS, USE PulseAll()
                }
                if (SIZE <= 1024)
                {
                    writeMutex.WaitOne();
                    Console.WriteLine($"['_'] FROM PRODUCER: FACTOR 1 is {vector1[i]}");
                    Console.WriteLine($"['_'] FROM PRODUCER: FACTOR 2 is {vector2[i]}");
                    Console.WriteLine($"['_'] FROM PRODUCER: RESULT IS {vector1[i] * vector2[i]}");
                    Console.WriteLine();
                    writeMutex.ReleaseMutex();
                }
            }

        }
        static void Consumer()
        {
            while (processed < SIZE)
            {
                int number = 0;
                lock (members)
                {
                    while (members.Count == 0)
                    {
                        Monitor.Wait(members);
                    }

                    number = members.Dequeue();
                    linearcombination += number;
                    processed++;
                }
                if (SIZE <= 1024)
                {
                    writeMutex.WaitOne();
                    Console.WriteLine($"['_'] FROM CONSUMER: TAKEN MEMBER IS {number}");
                    Console.WriteLine($"['_'] FROM CONSUMER: CURRENT RESULT IS {linearcombination}");
                    Console.WriteLine();
                    writeMutex.ReleaseMutex();
                }
            }
        }
#endif

        static public void Main()
        {
            Seed();
            Thread producerThread = new Thread(Producer);
            Thread consumerThread = new Thread(Consumer);

            DateTime start = DateTime.Now;
            producerThread.Start();
            consumerThread.Start();

            producerThread.Join();
            consumerThread.Join();
            DateTime end = DateTime.Now;
            Console.WriteLine($"['_'] SIZE IS {SIZE}, {processed} ITEMS HAVE BEEN PROCESSED");
            Console.WriteLine($"['_'] TOTAL TIME IS {end - start}");

            if (SIZE <= 1024)
            {
                Console.WriteLine($"['_'] VECTOR 1 IS:");
                Console.Write("\t[");
                for (int i = 0; i < SIZE; i++)
                {
                    Console.Write(vector1[i] + ((i + 1 != SIZE) ? ", " : "]"));
                }
                Console.WriteLine();

                Console.WriteLine($"['_'] VECTOR 2 IS:");
                Console.Write("\t[");
                for (int i = 0; i < SIZE; i++)
                {
                    Console.Write(vector2[i] + ((i + 1 != SIZE) ? ", " : "]"));
                }
                Console.WriteLine();
            }

            Console.WriteLine($"['_'] RESULT IS: {linearcombination}");
        }
    }
}
