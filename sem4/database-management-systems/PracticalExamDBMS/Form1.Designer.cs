namespace PracticalExamDBMS
{
	partial class FormMain
	{
		/// <summary>
		/// Required designer variable.
		/// </summary>
		private System.ComponentModel.IContainer components = null;

		/// <summary>
		/// Clean up any resources being used.
		/// </summary>
		/// <param name="disposing">true if managed resources should be disposed; otherwise, false.</param>
		protected override void Dispose(bool disposing)
		{
			if (disposing && (components != null))
			{
				components.Dispose();
			}
			base.Dispose(disposing);
		}

		#region Windows Form Designer generated code

		/// <summary>
		/// Required method for Designer support - do not modify
		/// the contents of this method with the code editor.
		/// </summary>
		private void InitializeComponent()
		{
			this.dgvClients = new System.Windows.Forms.DataGridView();
			this.dgvMedicalImages = new System.Windows.Forms.DataGridView();
			this.label1 = new System.Windows.Forms.Label();
			this.label2 = new System.Windows.Forms.Label();
			this.button1 = new System.Windows.Forms.Button();
			((System.ComponentModel.ISupportInitialize)(this.dgvClients)).BeginInit();
			((System.ComponentModel.ISupportInitialize)(this.dgvMedicalImages)).BeginInit();
			this.SuspendLayout();
			// 
			// dgvClients
			// 
			this.dgvClients.ColumnHeadersHeightSizeMode = System.Windows.Forms.DataGridViewColumnHeadersHeightSizeMode.AutoSize;
			this.dgvClients.Location = new System.Drawing.Point(12, 32);
			this.dgvClients.Name = "dgvClients";
			this.dgvClients.RowHeadersWidth = 62;
			this.dgvClients.RowTemplate.Height = 28;
			this.dgvClients.Size = new System.Drawing.Size(930, 367);
			this.dgvClients.TabIndex = 0;
			// 
			// dgvMedicalImages
			// 
			this.dgvMedicalImages.ColumnHeadersHeightSizeMode = System.Windows.Forms.DataGridViewColumnHeadersHeightSizeMode.AutoSize;
			this.dgvMedicalImages.Location = new System.Drawing.Point(948, 32);
			this.dgvMedicalImages.Name = "dgvMedicalImages";
			this.dgvMedicalImages.RowHeadersWidth = 62;
			this.dgvMedicalImages.RowTemplate.Height = 28;
			this.dgvMedicalImages.Size = new System.Drawing.Size(891, 367);
			this.dgvMedicalImages.TabIndex = 1;
			// 
			// label1
			// 
			this.label1.AutoSize = true;
			this.label1.Location = new System.Drawing.Point(12, 9);
			this.label1.Name = "label1";
			this.label1.Size = new System.Drawing.Size(57, 20);
			this.label1.TabIndex = 2;
			this.label1.Text = "Clients";
			// 
			// label2
			// 
			this.label2.AutoSize = true;
			this.label2.Location = new System.Drawing.Point(1719, 9);
			this.label2.Name = "label2";
			this.label2.Size = new System.Drawing.Size(120, 20);
			this.label2.TabIndex = 3;
			this.label2.Text = "Medical Images";
			// 
			// button1
			// 
			this.button1.Location = new System.Drawing.Point(16, 406);
			this.button1.Name = "button1";
			this.button1.Size = new System.Drawing.Size(1823, 32);
			this.button1.TabIndex = 4;
			this.button1.Text = "UPDATE";
			this.button1.UseVisualStyleBackColor = true;
			this.button1.Click += new System.EventHandler(this.button1_Click);
			// 
			// Form1
			// 
			this.AutoScaleDimensions = new System.Drawing.SizeF(9F, 20F);
			this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
			this.ClientSize = new System.Drawing.Size(1851, 450);
			this.Controls.Add(this.button1);
			this.Controls.Add(this.label2);
			this.Controls.Add(this.label1);
			this.Controls.Add(this.dgvMedicalImages);
			this.Controls.Add(this.dgvClients);
			this.Name = "Form1";
			this.Text = "Form1";
			this.Load += new System.EventHandler(this.Form1_Load);
			((System.ComponentModel.ISupportInitialize)(this.dgvClients)).EndInit();
			((System.ComponentModel.ISupportInitialize)(this.dgvMedicalImages)).EndInit();
			this.ResumeLayout(false);
			this.PerformLayout();

		}

		#endregion

		private System.Windows.Forms.DataGridView dgvClients;
		private System.Windows.Forms.DataGridView dgvMedicalImages;
		private System.Windows.Forms.Label label1;
		private System.Windows.Forms.Label label2;
		private System.Windows.Forms.Button button1;
	}
}

