using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Sockets;
using System.Net;
using System.Text;
using System.Threading.Tasks;

namespace Lab04HTTP
{
    public class ConnectionInformation
    {
        public Socket Socket { get; set; }
        public EndPoint EndPoint { get; set; }
        public Uri Uri { get; set; }
        public bool Closed { get; set; } = false;
    }

    public class Data
    {
        public MemoryStream DataStream { get; set; }
        public byte[] ResponseBuffer { get; set; }
        public byte[] RequestBuffer { get; set; }
        public int BytesReceived { get; set; }
    }

    public class OperationSnapshot
    {
        public ConnectionInformation ConnectionInformation { get; set; }
        public Data Data { get; set; }
    }

    static public class HTTPHandler
    {
        static public byte[] PrepareRequest(Uri uri)
        {
            string request = $"GET {uri.AbsolutePath} HTTP/1.1\r\n" + $"Host: {uri.Host}\r\n" + "Connection: close\r\n" + "\r\n";
            return Encoding.ASCII.GetBytes(request);
        }
        
        static public Tuple<string, string> GetHeadersAndContent(string rawResponse)
        {
            List<string> parts = rawResponse.Split("\r\n\r\n", 2).ToList();
            return new(parts[0], parts[1]);
        }
    }
}
