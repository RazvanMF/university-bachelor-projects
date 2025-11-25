#include "GUI.h"
#include "BioBacTableModel.h"

void GUI::initGUI()
{
	layout = new QVBoxLayout{ this };

	this->setWindowTitle(this->name.c_str());
	this->setFixedSize(600, 400);

	combo = new QComboBox{};
	combo->addItem("All studied bacteria");
	for (auto x : this->bacteria_spec) {
		combo->addItem(x.c_str());
	}
	combo->setCurrentIndex(0);
	layout->addWidget(combo);

	data_table = new QTableView{};
	data_table->setModel(model);
	layout->addWidget(data_table);

	add_prompt = new QFormLayout{};
	name_lb = new QLabel{}; spec_lb = new QLabel{}; size_lb = new QLabel{}; disease_lb = new QLabel{};
	name_lb->setText("Name:"); spec_lb->setText("Species:"); size_lb->setText("Size:"); disease_lb->setText("Diseases (separated by ,):");
	name_tx = new QLineEdit{}; spec_tx = new QLineEdit{}; size_tx = new QLineEdit{}; disease_tx = new QLineEdit{};

	add_prompt->addRow(name_lb, name_tx);
	add_prompt->addRow(spec_lb, spec_tx);
	add_prompt->addRow(size_lb, size_tx);
	add_prompt->addRow(disease_lb, disease_tx);
	add_button = new QPushButton{};
	add_button->setText("Add Bacterium to database");
	layout->addLayout(add_prompt);
	layout->addWidget(add_button);

	connecter();

}

void GUI::connecter()
{
	QObject::connect(combo, &QComboBox::currentIndexChanged, this, [this] {
		std::string value = combo->currentText().toStdString();
		if (value == "All studied bacteria") {
			model->setFilterRegularExpression(cont_ref->regularizedBacteria(owner).c_str());
			model->setFilterKeyColumn(1);
			model->sort(0);
		}
		else {
			model->setFilterRegularExpression(cont_ref->regularizedBacteria(owner, value).c_str());
			model->setFilterKeyColumn(1);
			model->sort(0);
		}
		});
	QObject::connect(add_button, &QPushButton::clicked, this, [this] {
		std::vector<std::string> tokens;
		tokens.push_back(name_tx->text().toStdString());
		tokens.push_back(spec_tx->text().toStdString());
		tokens.push_back(size_tx->text().toStdString());
		tokens.push_back(disease_tx->text().toStdString());
		try {
			cont_ref->createBacteriaFromTokens(tokens);
			data_table->setModel(true_model);
			true_model->dataChanged(true_model->index(0, 0), true_model->index(true_model->rowCount(), true_model->columnCount()));
			true_model->layoutChanged();
			data_table->setModel(model);
		}
		catch (std::runtime_error& e) {
			QMessageBox::warning(this, "Error", "Bacterium already inside", QMessageBox::Ok);
		}

		});
}
