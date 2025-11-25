#include "Repository.h"

#include <fstream>
#include <sstream>
#include <vector>

DoctorRepository::DoctorRepository()
{
	readFromFile();
}

void DoctorRepository::readFromFile()
{
	std::ifstream fin{};
	fin.open("doctors.txt", std::ios::in);
	while (!fin.eof()) {
		std::string line;
		std::getline(fin, line);
		std::stringstream line_stream{line};
		std::vector<std::string> tokens;
		while (!line_stream.eof()) {
			std::string tkn;
			std::getline(line_stream, tkn, ',');
			tokens.push_back(tkn);
		}

		if (tokens.size() != 2)
			throw std::runtime_error{ "error while reading doctor" };

		Doctor new_doctor{ tokens[0], tokens[1] };
		doctors.push_back(new_doctor);
	}
	fin.close();
}

void DoctorRepository::addDoctor(Doctor doctor)
{
	doctors.push_back(doctor);
}

std::vector<Doctor> DoctorRepository::returnRepo()
{
	return doctors;
}

PatientRepository::PatientRepository()
{
	readFromFile();
}

void PatientRepository::readFromFile()
{
	std::ifstream fin{};
	fin.open("patients.txt", std::ios::in);
	while (!fin.eof()) {
		std::string line;
		std::getline(fin, line);
		std::stringstream line_stream{ line };
		std::vector<std::string> tokens;
		while (!line_stream.eof()) {
			std::string tkn;
			std::getline(line_stream, tkn, ',');
			tokens.push_back(tkn);
		}

		if (tokens.size() == 1 && tokens[0] == "") {
			fin.close();
			return;
		}

		if (tokens.size() != 5)
			throw std::runtime_error{ "error while reading patient" };

		Patient new_patient{ tokens[0], tokens[1], tokens[2], tokens[3], tokens[4] };
		patients.push_back(new_patient);
	}
	fin.close();
}

void PatientRepository::writeToFile()
{
	std::ofstream fout{};
	fout.open("patients.txt", std::ios::out);
	for (Patient& p : patients) {
		std::string text;
		text += p.getName() + "," + p.getDiagnosis() + "," + p.getSpecialization() + "," + p.getDoctor() + "," + p.getAdmission() + "\n";
		fout << text;
	}
	fout.close();
}

void PatientRepository::addPatient(Patient patient)
{
	patients.push_back(patient);
}

std::vector<Patient> PatientRepository::returnRepo()
{
	return patients;
}
