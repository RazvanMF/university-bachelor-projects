namespace Lab04HTTP
{
    internal class Program
    {
        static void Main(string[] args)
        {
            List<Uri> downloadLinks = new List<Uri>();
            Seed(downloadLinks);
            EventDriven.Execute(downloadLinks);
            //TaskDriven.Execute(downloadLinks);
            //TaskAsyncDriven.Execute(downloadLinks);

        }

        static private void Seed(List<Uri> downloadLinks)
        {
            downloadLinks.Add(new Uri("http://httpforever.com/"));
            downloadLinks.Add(new Uri("https://www.gnu.org/software/wget/"));
            downloadLinks.Add(new Uri("http://http.badssl.com"));
            downloadLinks.Add(new Uri("http://example.org"));
            downloadLinks.Add(new Uri("http://httpbin.org"));
            downloadLinks.Add(new Uri("http://www.slackware.com/"));
            downloadLinks.Add(new Uri("http://example.ro/"));
            downloadLinks.Add(new Uri("http://neverssl.com"));
        }
    }
}
