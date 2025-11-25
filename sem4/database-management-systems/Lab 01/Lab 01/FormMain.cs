using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;
using System.Data;
using System.Data.SqlClient;
using System.Windows.Forms.VisualStyles;

using System.Configuration;

namespace Lab_01
{
    public partial class FormMain : Form
    {
        private string connectionString = @"Data Source=DESKTOP-MAIN;" +
                                  @"Initial Catalog=ExamDB;" +
                                  @"Integrated Security=true;";
        private SqlConnection conn;

        private SqlDataAdapter daChild;
        private SqlDataAdapter daParent;

        private DataSet ds;

        private SqlCommandBuilder cmdBuilder;

        private string queryChild;
        private string queryParent;

        private string parentTableFromSettings;
        private string childTableFromSettings;


        public FormMain()
        {
            parentTableFromSettings = ConfigurationManager.AppSettings["parentTable"];
            childTableFromSettings = ConfigurationManager.AppSettings["childTable"];

            InitializeComponent();
            InitializeData();

            labelParent.Text = "Main Parent - " + parentTableFromSettings;
            labelChild.Text = "Main Child -  " + childTableFromSettings;
        }

        private void Form1_Load(object sender, EventArgs e)
        {

        }

        private void InitializeData()
        {
            conn = new SqlConnection(connectionString);
            conn.Open();
            queryChild = $"SELECT * FROM [{childTableFromSettings}]";
            queryParent = $"SELECT * FROM [{parentTableFromSettings}]";

            daChild = new SqlDataAdapter(queryChild, conn);
            daParent = new SqlDataAdapter(queryParent, conn);

            ds = new DataSet();

            daChild.Fill(ds, childTableFromSettings);
            daParent.Fill(ds, parentTableFromSettings);

            cmdBuilder = new SqlCommandBuilder(daChild);

            ds.Relations.Add("PrimaryFK", 
                ds.Tables[parentTableFromSettings].Columns[ConfigurationManager.AppSettings["parentColumnConstraint"]],
                ds.Tables[childTableFromSettings].Columns[ConfigurationManager.AppSettings["childColumnConstraint"]]);

            this.dataGridViewLocations.DataSource = ds.Tables[parentTableFromSettings];
            this.dataGridViewCharacters.DataSource = this.dataGridViewLocations.DataSource;
            this.dataGridViewCharacters.DataMember = "PrimaryFK";
        }

        private void button1_Click(object sender, EventArgs e)
        {
            try 
            {
                daChild.Update(ds, childTableFromSettings);
            }
            catch (Exception ex) 
            {
                throw ex;
            }
            
        }
    }
}
