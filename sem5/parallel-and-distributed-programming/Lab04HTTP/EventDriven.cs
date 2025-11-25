using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Linq;
using System.Net;
using System.Net.Sockets;
using System.Text;
using System.Threading.Tasks;

namespace Lab04HTTP
{
    static internal class EventDriven
    {
        private static CountdownEvent tillDownloadsComplete;
        static public void Execute(List<Uri> links)
        {
            tillDownloadsComplete = new CountdownEvent(links.Count);
            foreach (Uri uri in links)
            {
                Socket socket = new Socket(AddressFamily.InterNetwork, SocketType.Stream, ProtocolType.Tcp);
                EndPoint endPoint = new DnsEndPoint(uri.Host, 80);

                ConnectionInformation connectionInformation = new ConnectionInformation()
                {
                    Socket = socket,
                    EndPoint = endPoint,
                    Uri = uri
                };
                Data data = new Data()
                {
                    DataStream = new MemoryStream(),
                    RequestBuffer = new byte[1024],
                    ResponseBuffer = new byte[1024],
                    BytesReceived = 0
                };

                OperationSnapshot snapshot = new OperationSnapshot()
                {
                    ConnectionInformation = connectionInformation,
                    Data = data
                };

                socket.BeginConnect(endPoint, result => OnConnect(result, snapshot), null);
            }
            tillDownloadsComplete.Wait();
            Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.SUCCESS, "OPERATION SUCCESSFULLY COMPLETED");
        }

        static private void OnConnect(IAsyncResult result, OperationSnapshot snapshot)
        {
            try
            {
                snapshot.ConnectionInformation.Socket.EndConnect(result);
                Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.SUCCESS, $"CONNECTION OPERATION FOR URL {snapshot.ConnectionInformation.Uri.AbsoluteUri} SUCCESSFULLY COMPLETED");

                snapshot.Data.RequestBuffer = HTTPHandler.PrepareRequest(snapshot.ConnectionInformation.Uri);
                snapshot.ConnectionInformation.Socket.BeginSend(snapshot.Data.RequestBuffer, 0, snapshot.Data.RequestBuffer.Length, SocketFlags.None, result => OnSend(result, snapshot), null);
            }
            catch (Exception ex)
            {
                Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.ERROR, $"SYSTEM FAILURE AT CONNECT: {ex.Message}");
                OnCloseSocket(snapshot);
            }
        }

        private static void OnSend(IAsyncResult result, OperationSnapshot snapshot)
        {
            try
            {
                snapshot.ConnectionInformation.Socket.EndSend(result);
                Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.SUCCESS, $"SUCCESSFULLY SENT REQUEST TO {snapshot.ConnectionInformation.Uri.AbsoluteUri}");

                snapshot.ConnectionInformation.Socket.BeginReceive(snapshot.Data.ResponseBuffer, 0, snapshot.Data.ResponseBuffer.Length, SocketFlags.None, result => OnReceive(result, snapshot), null);
            }
            catch (Exception ex)
            {
                Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.ERROR, $"SYSTEM FAILURE AT CONNECT: {ex.Message}");
                OnCloseSocket(snapshot);
            }
        }

        private static void OnReceive(IAsyncResult result, OperationSnapshot snapshot)
        {
            try
            {
                int bytesReceived = snapshot.ConnectionInformation.Socket.EndReceive(result);

                if (bytesReceived > 0)
                {
                    Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.SUCCESS, $"SUCCESSFULLY DOWNLOADED {bytesReceived} BYTES FROM {snapshot.ConnectionInformation.Uri.AbsoluteUri}");
                    snapshot.Data.DataStream.Write(snapshot.Data.ResponseBuffer, 0, bytesReceived);
                    snapshot.Data.BytesReceived += bytesReceived;

                    snapshot.ConnectionInformation.Socket.BeginReceive(snapshot.Data.ResponseBuffer, 0, snapshot.Data.ResponseBuffer.Length, SocketFlags.None, result => OnReceive(result, snapshot), snapshot);
                }
                else
                {
                    Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.SUCCESS, $"DOWNLOAD FROM URL {snapshot.ConnectionInformation.Uri.AbsoluteUri} SUCCESSFULLY COMPLETED.\n\tDOWNLOADED {snapshot.Data.BytesReceived} BYTES.");
                    OnSave(snapshot);
                    OnCloseSocket(snapshot);
                }
            }
            catch (Exception ex)
            {
                Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.ERROR, $"SYSTEM FAILURE AT RECEIVE: {ex.Message}");
                OnCloseSocket(snapshot);
            }
        }

        private static void OnSave(OperationSnapshot snapshot)
        {
            DirectoryInfo dir = Directory.CreateDirectory(Path.Combine(Directory.GetCurrentDirectory(), "event-driven"));
            string filename = $"{Guid.NewGuid().ToString().Substring(0, 8)}-{snapshot.ConnectionInformation.Uri.Host}.html";
            FileStream file = File.Create(Path.Combine(dir.FullName, filename));

            Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.INFO, $"FILE \"{filename}\" HAS BEEN CREATED FOR {snapshot.ConnectionInformation.Uri.AbsoluteUri} INSIDE \"event-driven\".");
            Tuple<string, string> headerAndContent = HTTPHandler.GetHeadersAndContent(Encoding.ASCII.GetString(snapshot.Data.DataStream.ToArray()));
            file.Write(Encoding.ASCII.GetBytes(headerAndContent.Item2), 0, headerAndContent.Item2.Length);
            file.Close();
        }

        private static void OnCloseSocket(OperationSnapshot snapshot)
        {
            snapshot.ConnectionInformation.Socket.Close();
            Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.INFO, $"SOCKET FOR URL {snapshot.ConnectionInformation.Uri.AbsoluteUri} CLOSED.");
            tillDownloadsComplete.Signal();
        }
    }
}
