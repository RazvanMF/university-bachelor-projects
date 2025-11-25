using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Sockets;
using System.Net;
using System.Text;
using System.Threading.Tasks;

namespace Lab04HTTP
{
    internal static class TaskDriven
    {
        private static CountdownEvent tillDownloadsComplete;
        static public void Execute(List<Uri> links)
        {
            tillDownloadsComplete = new CountdownEvent(links.Count);
            List<Task> operations = new List<Task>();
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

                operations.Add(new Task(() => DownloadOperation(snapshot)));
            }

            foreach (Task task in operations)
            {
                task.Start();
            }
            tillDownloadsComplete.Wait();
        }

        private static void DownloadOperation(OperationSnapshot snapshot)
        {
            //Connect(snapshot).Wait();
            //Send(snapshot).Wait();
            //Receive(snapshot).Wait();
            //Save(snapshot).Wait();

            try
            {
                //Connect(snapshot).ContinueWith(result => Send(snapshot).ContinueWith(result => Receive(snapshot).ContinueWith(result => Save(snapshot))));
                Connect(snapshot).ContinueWith(result => {
                    try
                    {
                        Send(snapshot).ContinueWith(result =>
                        {
                            try
                            {
                                Receive(snapshot).ContinueWith(result =>
                                {
                                    Save(snapshot);
                                });
                            }
                            catch (Exception ex) 
                            {
                                Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.CRITICAL, $"GENERAL SYSTEM FAILURE: {ex.Message}");
                                return;
                            }
                        });
                    }
                    catch (Exception ex)
                    {
                        Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.CRITICAL, $"GENERAL SYSTEM FAILURE: {ex.Message}");
                        return;
                    }
                });
            }
            catch(Exception ex)
            {
                Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.CRITICAL, $"GENERAL SYSTEM FAILURE: {ex.Message}");
            }
        }

        private static Task Connect(OperationSnapshot snapshot)
        {
            TaskCompletionSource<object> taskCompletionSource = new TaskCompletionSource<object>();
            if (snapshot.ConnectionInformation.Closed == true)
                throw new Exception($"SOCKET FOR {snapshot.ConnectionInformation.Uri.AbsoluteUri} WAS CLOSED AND AN OPERATION ON IT FOLLOWED");

            snapshot.ConnectionInformation.Socket.BeginConnect(snapshot.ConnectionInformation.EndPoint, result =>
            {
                try
                {
                    snapshot.ConnectionInformation.Socket.EndConnect(result);
                    Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.SUCCESS, $"CONNECTION OPERATION FOR URL {snapshot.ConnectionInformation.Uri.AbsoluteUri} SUCCESSFULLY COMPLETED");
                    taskCompletionSource.SetResult(result);
                }
                catch (Exception ex)
                {
                    Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.ERROR, $"SYSTEM FAILURE AT CONNECT: {ex.Message}");
                    taskCompletionSource.SetException(ex);

                    snapshot.ConnectionInformation.Socket.Close();
                    snapshot.ConnectionInformation.Closed = true;
                    Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.INFO, $"SOCKET FOR URL {snapshot.ConnectionInformation.Uri.AbsoluteUri} CLOSED.");
                    tillDownloadsComplete.Signal();

                }
            }, null);
            return taskCompletionSource.Task;
        }

        private static Task Send(OperationSnapshot snapshot)
        {
            byte[] request = HTTPHandler.PrepareRequest(snapshot.ConnectionInformation.Uri);

            TaskCompletionSource<object> taskCompletionSource = new TaskCompletionSource<object>();
            if (snapshot.ConnectionInformation.Closed == true)
                throw new Exception($"SOCKET FOR {snapshot.ConnectionInformation.Uri.AbsoluteUri} WAS CLOSED AND AN OPERATION ON IT FOLLOWED");
            snapshot.ConnectionInformation.Socket.BeginSend(request, 0, request.Length, SocketFlags.None, result =>
            {
                try
                {
                    snapshot.ConnectionInformation.Socket.EndSend(result);
                    Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.SUCCESS, $"SUCCESSFULLY SENT REQUEST TO {snapshot.ConnectionInformation.Uri.AbsoluteUri}");
                    taskCompletionSource.SetResult(result);
                }
                catch (Exception ex) 
                {
                    Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.ERROR, $"SYSTEM FAILURE AT SEND: {ex.Message}");
                    taskCompletionSource.SetException(ex);

                    snapshot.ConnectionInformation.Socket.Close();
                    snapshot.ConnectionInformation.Closed = true;
                    Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.INFO, $"SOCKET FOR URL {snapshot.ConnectionInformation.Uri.AbsoluteUri} CLOSED.");
                    tillDownloadsComplete.Signal();
                }
            }, null);
            return taskCompletionSource.Task;
        }

        private static Task Receive(OperationSnapshot snapshot)
        {
            TaskCompletionSource<object> taskCompletionSource = new TaskCompletionSource<object>();
            ReceiveRecursive(snapshot, taskCompletionSource);
            return taskCompletionSource.Task;
        }

        private static void ReceiveRecursive(OperationSnapshot snapshot, TaskCompletionSource<object> taskCompletionSource)
        {
            if (snapshot.ConnectionInformation.Closed == true)
                throw new Exception($"SOCKET FOR {snapshot.ConnectionInformation.Uri.AbsoluteUri} WAS CLOSED AND AN OPERATION ON IT FOLLOWED");

            snapshot.ConnectionInformation.Socket.BeginReceive(snapshot.Data.ResponseBuffer, 0, snapshot.Data.ResponseBuffer.Length, SocketFlags.None, result =>
            {
                try
                {
                    int bytesReceived = snapshot.ConnectionInformation.Socket.EndReceive(result);
                    if (bytesReceived > 0)
                    {
                        Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.SUCCESS, $"SUCCESSFULLY DOWNLOADED {bytesReceived} BYTES FROM {snapshot.ConnectionInformation.Uri.AbsoluteUri}");
                        snapshot.Data.DataStream.Write(snapshot.Data.ResponseBuffer, 0, bytesReceived);
                        snapshot.Data.BytesReceived += bytesReceived;

                        ReceiveRecursive(snapshot, taskCompletionSource);
                    }
                    else
                    {
                        Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.SUCCESS, $"DOWNLOAD FROM URL {snapshot.ConnectionInformation.Uri.AbsoluteUri} SUCCESSFULLY COMPLETED.\n\tDOWNLOADED {snapshot.Data.BytesReceived} BYTES.");
                        taskCompletionSource.SetResult(result);
                    }
                }
                catch(Exception ex)
                {
                    Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.ERROR, $"SYSTEM FAILURE AT RECEIVE: {ex.Message}");
                    taskCompletionSource.SetException(ex);

                    snapshot.ConnectionInformation.Socket.Close();
                    snapshot.ConnectionInformation.Closed = true;
                    Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.INFO, $"SOCKET FOR URL {snapshot.ConnectionInformation.Uri.AbsoluteUri} CLOSED.");
                    tillDownloadsComplete.Signal();
                }
            }, null);
        }
        
        private static Task Save(OperationSnapshot snapshot)
        {
            TaskCompletionSource taskCompletionSource = new TaskCompletionSource();

            DirectoryInfo dir = Directory.CreateDirectory(Path.Combine(Directory.GetCurrentDirectory(), "task-driven"));
            string filename = $"{Guid.NewGuid().ToString().Substring(0, 8)}-{snapshot.ConnectionInformation.Uri.Host}.html";
            FileStream file = File.Create(Path.Combine(dir.FullName, filename));

            Utils.WriteLineKaomojiParameterized(Utils.OPERATION_STATUS.INFO, $"FILE \"{filename}\" HAS BEEN CREATED FOR {snapshot.ConnectionInformation.Uri.AbsoluteUri} INSIDE \"task-driven\".");
            Tuple<string, string> headerAndContent = HTTPHandler.GetHeadersAndContent(Encoding.ASCII.GetString(snapshot.Data.DataStream.ToArray()));
            file.Write(Encoding.ASCII.GetBytes(headerAndContent.Item2), 0, headerAndContent.Item2.Length);
            file.Close();

            tillDownloadsComplete.Signal();
            return taskCompletionSource.Task;
        }
    }
}
