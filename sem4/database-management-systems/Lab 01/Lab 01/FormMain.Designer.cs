namespace Lab_01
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
			this.dataGridViewCharacters = new System.Windows.Forms.DataGridView();
			this.dataGridViewLocations = new System.Windows.Forms.DataGridView();
			this.labelChild = new System.Windows.Forms.Label();
			this.labelParent = new System.Windows.Forms.Label();
			this.button1 = new System.Windows.Forms.Button();
			((System.ComponentModel.ISupportInitialize)(this.dataGridViewCharacters)).BeginInit();
			((System.ComponentModel.ISupportInitialize)(this.dataGridViewLocations)).BeginInit();
			this.SuspendLayout();
			// 
			// dataGridViewCharacters
			// 
			this.dataGridViewCharacters.ColumnHeadersHeightSizeMode = System.Windows.Forms.DataGridViewColumnHeadersHeightSizeMode.AutoSize;
			this.dataGridViewCharacters.Location = new System.Drawing.Point(799, 56);
			this.dataGridViewCharacters.Name = "dataGridViewCharacters";
			this.dataGridViewCharacters.RowHeadersWidth = 62;
			this.dataGridViewCharacters.RowTemplate.Height = 28;
			this.dataGridViewCharacters.Size = new System.Drawing.Size(763, 717);
			this.dataGridViewCharacters.TabIndex = 0;
			// 
			// dataGridViewLocations
			// 
			this.dataGridViewLocations.ColumnHeadersHeightSizeMode = System.Windows.Forms.DataGridViewColumnHeadersHeightSizeMode.AutoSize;
			this.dataGridViewLocations.Location = new System.Drawing.Point(12, 56);
			this.dataGridViewLocations.Name = "dataGridViewLocations";
			this.dataGridViewLocations.RowHeadersWidth = 62;
			this.dataGridViewLocations.RowTemplate.Height = 28;
			this.dataGridViewLocations.Size = new System.Drawing.Size(781, 717);
			this.dataGridViewLocations.TabIndex = 2;
			// 
			// labelChild
			// 
			this.labelChild.AutoSize = true;
			this.labelChild.Font = new System.Drawing.Font("Arial Narrow", 16F, System.Drawing.FontStyle.Regular, System.Drawing.GraphicsUnit.Point, ((byte)(0)));
			this.labelChild.ForeColor = System.Drawing.Color.FromArgb(((int)(((byte)(255)))), ((int)(((byte)(128)))), ((int)(((byte)(0)))));
			this.labelChild.Location = new System.Drawing.Point(792, 16);
			this.labelChild.Name = "labelChild";
			this.labelChild.Size = new System.Drawing.Size(302, 37);
			this.labelChild.TabIndex = 4;
			this.labelChild.Text = "Main Child - VANISHED";
			// 
			// labelParent
			// 
			this.labelParent.AutoSize = true;
			this.labelParent.Font = new System.Drawing.Font("Arial Narrow", 16F, System.Drawing.FontStyle.Regular, System.Drawing.GraphicsUnit.Point, ((byte)(0)));
			this.labelParent.ForeColor = System.Drawing.Color.FromArgb(((int)(((byte)(255)))), ((int)(((byte)(128)))), ((int)(((byte)(0)))));
			this.labelParent.Location = new System.Drawing.Point(5, 16);
			this.labelParent.Name = "labelParent";
			this.labelParent.Size = new System.Drawing.Size(320, 37);
			this.labelParent.TabIndex = 6;
			this.labelParent.Text = "Main Parent - VANISHED";
			// 
			// button1
			// 
			this.button1.BackColor = System.Drawing.Color.FromArgb(((int)(((byte)(255)))), ((int)(((byte)(128)))), ((int)(((byte)(0)))));
			this.button1.Font = new System.Drawing.Font("Arial Narrow", 16F, System.Drawing.FontStyle.Regular, System.Drawing.GraphicsUnit.Point, ((byte)(0)));
			this.button1.ForeColor = System.Drawing.Color.Black;
			this.button1.Location = new System.Drawing.Point(12, 779);
			this.button1.Name = "button1";
			this.button1.Size = new System.Drawing.Size(1550, 49);
			this.button1.TabIndex = 8;
			this.button1.Text = "UPDATE";
			this.button1.UseVisualStyleBackColor = false;
			this.button1.Click += new System.EventHandler(this.button1_Click);
			// 
			// FormMain
			// 
			this.AutoScaleDimensions = new System.Drawing.SizeF(9F, 20F);
			this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
			this.BackColor = System.Drawing.Color.Black;
			this.ClientSize = new System.Drawing.Size(1574, 840);
			this.Controls.Add(this.button1);
			this.Controls.Add(this.labelParent);
			this.Controls.Add(this.labelChild);
			this.Controls.Add(this.dataGridViewLocations);
			this.Controls.Add(this.dataGridViewCharacters);
			this.FormBorderStyle = System.Windows.Forms.FormBorderStyle.Fixed3D;
			this.Name = "FormMain";
			this.RightToLeft = System.Windows.Forms.RightToLeft.No;
			this.Text = "Laboratory 1 - Yakuza Character Display";
			this.Load += new System.EventHandler(this.Form1_Load);
			((System.ComponentModel.ISupportInitialize)(this.dataGridViewCharacters)).EndInit();
			((System.ComponentModel.ISupportInitialize)(this.dataGridViewLocations)).EndInit();
			this.ResumeLayout(false);
			this.PerformLayout();

        }

        #endregion

        private System.Windows.Forms.DataGridView dataGridViewCharacters;
        private System.Windows.Forms.DataGridView dataGridViewLocations;
        private System.Windows.Forms.Label labelChild;
        private System.Windows.Forms.Label labelParent;
        private System.Windows.Forms.Button button1;
    }
}

