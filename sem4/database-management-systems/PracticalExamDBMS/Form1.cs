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

namespace PracticalExamDBMS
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

		private string parentQuery;
		private string childQuery;

		private string parentTable = "Client";
		private string childTable = "MedicalImage";


		public FormMain()
		{
			InitializeComponent();
			InitializeData();
		}

		private void Form1_Load(object sender, EventArgs e)
		{

		}

		private void InitializeData()
		{
			conn = new SqlConnection(connectionString);
			conn.Open();
			childQuery = $"SELECT * FROM [{childTable}]";
			parentQuery = $"SELECT * FROM [{parentTable}]";

			daChild = new SqlDataAdapter(childQuery, conn);
			daParent = new SqlDataAdapter(parentQuery, conn);

			ds = new DataSet();

			daChild.Fill(ds, childTable);
			daParent.Fill(ds, parentTable);

			cmdBuilder = new SqlCommandBuilder(daChild);

			ds.Relations.Add("PrimaryFK",
				ds.Tables[parentTable].Columns["cid"],
				ds.Tables[childTable].Columns["cid"]);

			//this.dgvClients.DataSource = ds.Tables[parentTable];
			//this.dgvMedicalImages.DataSource = this.dgvClients.DataSource;
			//this.dgvMedicalImages.DataMember = "PrimaryFK";

			BindingSource bsParent = new BindingSource();
			bsParent.DataSource = ds.Tables[parentTable];
			BindingSource bsChild = new BindingSource(bsParent, "PrimaryFK");

			this.dgvClients.DataSource = bsParent;
			this.dgvMedicalImages.DataSource = bsChild;
		}

		private void button1_Click(object sender, EventArgs e)
		{
			try
			{
				daChild.Update(ds, childTable);
			}
			catch (Exception ex)
			{
				throw ex;
			}

		}
	}
}
