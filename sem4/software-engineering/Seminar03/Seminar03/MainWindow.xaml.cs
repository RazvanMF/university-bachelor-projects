using System.Text;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Navigation;
using System.Windows.Shapes;
using System.IO;
using System.Diagnostics;
using System.Media;

namespace Seminar03
{
    /// <summary>
    /// Interaction logic for MainWindow.xaml
    /// </summary>
    public partial class MainWindow : Window
    {
        public MainWindow()
        {
            InitializeComponent();
        }

        private void Image_MouseEnter(object sender, MouseEventArgs e)
        {
            bigImage.Source = ((Image)sender).Source;
        }

        private void Image_MouseLeftButtonDown(object sender, MouseButtonEventArgs e)
        {
            //changeImage.Source = ((Image)sender).Source;
            changeImageBrush.ImageSource = ((Image)sender).Source;
        }

        private void resetButton_Click(object sender, RoutedEventArgs e)
        {
            SoundPlayer sound = new SoundPlayer("vine-boom.wav");
            sound.Play();
            inputTextBox.Text = "";
            targetTextBox.Text = "";
            //changeImage.Source = null;
            changeImageBrush.ImageSource = null;
        }

        private void saveButton_Click(object sender, RoutedEventArgs e)
        {

            FileStream fileDescriptor = File.Create("image.txt");
            fileDescriptor.Close();

            string text = targetTextBox.Text;
            //string imagePath = (changeImage.Source != null) ? changeImage.Source.ToString() : "no path";
            string imagePath = (changeImageBrush.ImageSource != null) ? changeImageBrush.ImageSource.ToString() : "no path";
            File.WriteAllText("image.txt", text + "\n" + imagePath);

            Process.Start("notepad.exe", "image.txt");
        }

        private void inputTextBox_KeyUp(object sender, KeyEventArgs e)
        {
            targetTextBox.Text = ((TextBox)sender).Text;
        }
    }
}