#include "DoctorView.h"
#include <algorithm>
#include <time.h>

void DoctorView::initGUI()
{
	this->setWindowTitle(this->name.c_str());
	this->setFixedSize(600, 400);

	this->layout = new QVBoxLayout{ this };

	this->patient_table = new QTableWidget{};
	refreshTable();

	this->only_own = new QCheckBox{};
	only_own->setChecked(false);
	only_own->setText("See only currently treating patients");
	layout->addWidget(only_own);

	layout->addWidget(patient_table);

	this->add_prompts = new QFormLayout{};

	pat_name = new QLabel{}; diag_name = new QLabel{}; spec_name = new QLabel{}; doc_name = new QLabel{}; adm_name = new QLabel{};
	pat_text = new QLineEdit{}; diag_text = new QLineEdit{}; spec_text = new QLineEdit{}; doc_text = new QLineEdit{}; adm_text = new QLineEdit{};

	pat_name->setText("Patient name:"); diag_name->setText("Diagnosos:"); spec_name->setText("Specialization:"); doc_name->setText("Doctor:"); adm_name->setText("Admission date:");
	add_prompts->addRow(pat_name, pat_text);
	add_prompts->addRow(diag_name, diag_text);
	add_prompts->addRow(spec_name, spec_text);
	add_prompts->addRow(doc_name, doc_text);
	add_prompts->addRow(adm_name, adm_text);
	layout->addLayout(add_prompts);

	add_button = new QPushButton{};
	add_button->setText("Add new patient");
	layout->addWidget(add_button);

	connecter();
}

void DoctorView::connecter()
{
	QObject::connect(only_own, &QCheckBox::clicked, this, [this] {
		if (this->only_own->isChecked() == true)
			for (int i = 0; i < this->patient_table->rowCount(); i++) {
				patient_table->showRow(i);
				if (patient_table->item(i, 3)->text().toStdString() != this->name)
					patient_table->hideRow(i);
			}
		else
			for (int i = 0; i < this->patient_table->rowCount(); i++) {
				patient_table->showRow(i);
			}
	});

	QObject::connect(add_button, &QPushButton::clicked, this, [this] {
		std::string _name, _diag, _spec, _doc, _adm;
		_name = this->pat_text->text().toStdString();
		_diag = this->diag_text->text().toStdString();
		_spec = this->spec_text->text().toStdString();
		_doc = this->doc_text->text().toStdString();
		_adm = this->adm_text->text().toStdString();

		time_t rawtime;
		struct tm* timeinfo;
		char buffer[80];

		time(&rawtime);
		timeinfo = localtime(&rawtime);

		strftime(buffer, sizeof(buffer), "%d/%m/%Y", timeinfo);
		std::string str(buffer);

		if (_name == "" || _adm != str)
			throw std::runtime_error{ "bozo" };

		if (_diag == "")
			_diag = "undiagnosed";

		controller_ref->addToPatientRepository(_name, _diag, _spec, _doc, _adm);
		overseer->notify();

	});

}

void DoctorView::refreshTable()
{
	this->patient_table->clear();
	this->patient_table->setRowCount(0);
	this->patient_table->setColumnCount(0);
	patient_table->setColumnCount(5);
	patient_table->setHorizontalHeaderItem(0, new QTableWidgetItem{ "Name" });
	patient_table->setHorizontalHeaderItem(1, new QTableWidgetItem{ "Diagnosis" });
	patient_table->setHorizontalHeaderItem(2, new QTableWidgetItem{ "Specialization" });
	patient_table->setHorizontalHeaderItem(3, new QTableWidgetItem{ "Doctor" });
	patient_table->setHorizontalHeaderItem(4, new QTableWidgetItem{ "Admission Date" });

	std::vector<Patient> elems;
	for (Patient& pat : controller_ref->getAllPatients()) {
		if (pat.getDiagnosis() == "undiagnosed" || pat.getSpecialization() == this->specialization || pat.getDoctor() == this->name) {
			elems.push_back(pat);
		}
	}

	std::sort(elems.begin(), elems.end(), [](Patient a, Patient b) {return a.rev_admission < b.rev_admission; });
	for (Patient& pat : elems) {
		patient_table->insertRow(patient_table->rowCount());
		patient_table->setItem(patient_table->rowCount() - 1, 0, new QTableWidgetItem{ pat.getName().c_str() });
		patient_table->setItem(patient_table->rowCount() - 1, 1, new QTableWidgetItem{ pat.getDiagnosis().c_str() });
		patient_table->setItem(patient_table->rowCount() - 1, 2, new QTableWidgetItem{ pat.getSpecialization().c_str() });
		patient_table->setItem(patient_table->rowCount() - 1, 3, new QTableWidgetItem{ pat.getDoctor().c_str() });
		patient_table->setItem(patient_table->rowCount() - 1, 4, new QTableWidgetItem{ pat.getAdmission().c_str() });
		if (pat.getDoctor() == this->name) {
			patient_table->item(patient_table->rowCount() - 1, 4)->setBackground(Qt::green);
			patient_table->item(patient_table->rowCount() - 1, 3)->setBackground(Qt::green);
			patient_table->item(patient_table->rowCount() - 1, 2)->setBackground(Qt::green);
			patient_table->item(patient_table->rowCount() - 1, 1)->setBackground(Qt::green);
			patient_table->item(patient_table->rowCount() - 1, 0)->setBackground(Qt::green);
		}
	}
}

void DoctorView::update()
{
	refreshTable();
	if (this->only_own->isChecked() == true)
		for (int i = 0; i < this->patient_table->rowCount(); i++) {
			patient_table->showRow(i);
			if (patient_table->item(i, 3)->text().toStdString() != this->name)
				patient_table->hideRow(i);
		}
	else
		for (int i = 0; i < this->patient_table->rowCount(); i++) {
			patient_table->showRow(i);
		}
}
