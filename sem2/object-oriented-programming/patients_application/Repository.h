#pragma once
#include "Domain.h"
#include <vector>

class DoctorRepository
{
private:
	std::vector<Doctor> doctors;

public:
	DoctorRepository();
	void readFromFile();
	void addDoctor(Doctor doctor);
	std::vector<Doctor> returnRepo();

};

class PatientRepository
{
private:
	std::vector<Patient> patients;

public:
	PatientRepository();
	void readFromFile();
	void writeToFile();
	void addPatient(Patient patient);
	std::vector<Patient> returnRepo();

};
