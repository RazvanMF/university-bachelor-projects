using System.Runtime.InteropServices;
using System.Security.Cryptography;
using System.Threading;

namespace Lab01UnderCS;

internal class SecondaryValue
{
    public int Value { get; set; }
    public List<PrimaryValue> primaryValues { get; set; } = new List<PrimaryValue>();
    public SecondaryValue(int value)
    {
        Value = value;

    }
}

internal class PrimaryValue
{
    public int Value { get; set; }
    public List<SecondaryValue> SecondaryValues { get; set; }

    public PrimaryValue(int value)
    {
        Value = value;
        SecondaryValues = new List<SecondaryValue>();
    }
}

internal class Program
{
    [DllImport("kernel32.dll")]
    static extern uint GetCurrentThreadId();

    const int PRIMARIES = 64;
    const int SECONDARIES = 32;
    const int SUMMATIONLOW = 2;
    const int SUMMATIONHIGH = 4;
    const int THREADS = 8;
    const int ALLOPERATIONS = 32 * 32 * 32 * 32 * 32;

    static List<Thread> threads = new List<Thread>();
    static List<Mutex> mutexes = new List<Mutex>();
    static Mutex writeMutex = new Mutex();

    static List<PrimaryValue> PrimaryValues { get; set; } = new List<PrimaryValue>();
    static List<SecondaryValue> SecondaryValues { get; set; } = new List<SecondaryValue>();


    static void Seed()
    {

        for (int i = 0; i < SECONDARIES; i++)
        {
            SecondaryValues.Add(new SecondaryValue(0));
        }
        for (int i = 0; i < PRIMARIES; i++)
        {
            int noAdds = RandomNumberGenerator.GetInt32(SUMMATIONLOW, SUMMATIONHIGH + 1);
            PrimaryValues.Add(new PrimaryValue(RandomNumberGenerator.GetInt32(128)));
            HashSet<int> positions = new HashSet<int>();
            while (positions.Count != noAdds)
            {
                positions.Add(RandomNumberGenerator.GetInt32(0, SECONDARIES));
            }

            foreach (int position in positions)
            {
                PrimaryValues[i].SecondaryValues.Add(SecondaryValues[position]);
                SecondaryValues[position].Value += PrimaryValues[i].Value;
                SecondaryValues[position].primaryValues.Add(PrimaryValues[i]);
            }
        }
    }

    static void ThreadOperation(Mutex locker)
    {
        //int noOperations = RandomNumberGenerator.GetInt32((int)Math.Pow(2, 22), (int)Math.Pow(2, 24));
        int noOperations = ALLOPERATIONS / THREADS;
        writeMutex.WaitOne();
        Console.WriteLine($"['_'] THREAD #{GetCurrentThreadId()} (#{Environment.CurrentManagedThreadId} locally) WILL PERFORM {noOperations} OPERATIONS ON ARBITRARY PRIMARY VARIABLES.");
        writeMutex.ReleaseMutex();

        DateTime timeStampBeginning = DateTime.Now;
        for (int i = 0; i < noOperations; i++)
        {
            locker.WaitOne();
            int index = RandomNumberGenerator.GetInt32(0, PRIMARIES);
            lock (PrimaryValues[index])
            {
                int modification = RandomNumberGenerator.GetInt32(-64, 65);
                PrimaryValues[index].Value += modification;
                for (int j = 0; j < PrimaryValues[index].SecondaryValues.Count; j++)
                {
                    lock (PrimaryValues[index].SecondaryValues[j])
                    {
                        PrimaryValues[index].SecondaryValues[j].Value += modification;

                        //writeMutex.WaitOne();
                        //Console.WriteLine($"['_'] THREAD #{Environment.CurrentManagedThreadId} HAS MODIFIED PRIMARY VALUE #{index} FROM {PrimaryValues[index].SecondaryValues[j].Value - modification} TO {PrimaryValues[index].SecondaryValues[j].Value}.");
                        //writeMutex.ReleaseMutex();
                    }
                }
            }
            locker.ReleaseMutex();
        }
        DateTime timeStampEnd = DateTime.Now;
        writeMutex.WaitOne();
        Console.WriteLine($"['_'] THREAD #{GetCurrentThreadId()} (#{Environment.CurrentManagedThreadId} locally) HAS FINISHED EXECUTION.\n\tAVERAGE OPERATION DURATION: {(timeStampEnd - timeStampBeginning) / noOperations}\n\tTOTAL OPERATION DURATION: {timeStampEnd - timeStampBeginning}");
        writeMutex.ReleaseMutex();
    }

    static bool FinalConsistencyCheck()
    {
        for (int i = 0; i < SECONDARIES; i++)
        {
            int sum = 0;
            foreach (PrimaryValue primary in SecondaryValues[i].primaryValues)
            {
                sum += primary.Value;
            }
            if (sum != SecondaryValues[i].Value)
                return false;
        }
        return true;
    }

    static void RecurringConsistencyCheck()
    {
        while (!threads.All(thread => thread.IsAlive == false))
        {
            Thread.Sleep(RandomNumberGenerator.GetInt32(10, 20) * 100);
            for (int i = 0; i < THREADS; i++)
            {
                mutexes[i].WaitOne();
            }

            for (int i = 0; i < SECONDARIES; i++)
            {
                lock (SecondaryValues[i])
                {
                    int sum = 0;
                    foreach (PrimaryValue primary in SecondaryValues[i].primaryValues)
                    {
                        sum += primary.Value;
                    }
                    if (sum != SecondaryValues[i].Value)
                        throw new Exception("[X_X] CONSISTENCY CHECK FAILED.");
                }
            }

            writeMutex.WaitOne();
            Console.ForegroundColor = ConsoleColor.Green;
            Console.WriteLine("[^v^] CONSISTENCY CHECK PASSED.");
            Console.ForegroundColor = ConsoleColor.Gray;
            writeMutex.ReleaseMutex();

            for (int i = 0; i < THREADS; i++)
            {
                mutexes[i].ReleaseMutex();
            }

        }
    }

    static void Main(string[] args)
    {
        Seed();
        Console.WriteLine($"['_'] STATS:\n\tPRIMARY VALUES: {PRIMARIES}\n\tSECONDARY VALUES: {SECONDARIES}\n\tSECONDARY VALUES REFERENCED BY A SINGLE PRIMARY VALUE: {SUMMATIONLOW} - {SUMMATIONHIGH}\n\tNUMBER OF THREADS: {THREADS}");
        Console.WriteLine("=================================");

        DateTime startTime = DateTime.Now;
        for (int i = 0; i < THREADS; i++)
        {
            Mutex mutex = new Mutex();
            mutexes.Add(mutex);
            threads.Add(new Thread(() => ThreadOperation(mutex)));
            threads[i].Start();
        }

        Thread consistencyChecker = new Thread(RecurringConsistencyCheck);
        consistencyChecker.Start();

        for (int i = 0; i < THREADS; i++)
        {
            threads[i].Join();
        }
        consistencyChecker.Join();
        DateTime endTime = DateTime.Now;

        if (!FinalConsistencyCheck())
        {
            throw new Exception("[X_X] FINAL CONSISTENCY CHECK FAILED.");
        }

        Console.ForegroundColor = ConsoleColor.Green;
        Console.WriteLine("[^v^] FINAL CONSISTENCY CHECK PASSED.");
        Console.ForegroundColor = ConsoleColor.Gray;

        Console.WriteLine("=================================");
        Console.WriteLine("['_'] RESULTS:");
        int index = 1;
        foreach (SecondaryValue secondary in SecondaryValues)
        {
            int sum = 0;
            Console.Write($"SECONDARY #{index}: " + secondary.Value + " -> "); 
            index++;
            secondary.primaryValues.ForEach(x => { Console.Write(x.Value + " "); sum += x.Value; });
            Console.WriteLine();
        }

        Console.WriteLine();
        Console.WriteLine($"['_'] TOTAL EXECUTION TIME: {endTime - startTime}");
    }
}
