#pragma once
#include "Repository.h"
class Controller
{
private:
	DoctorRepository* doc_repo;
	PatientRepository* pat_repo;
public:
	Controller(DoctorRepository* _doc_repo, PatientRepository* _pat_repo) : doc_repo{ _doc_repo }, pat_repo{ _pat_repo } {}
	void addToDoctorRepository(std::string name, std::string specialization);
	void addToPatientRepository(std::string name, std::string diagnosis, std::string specialization, std::string doctor, std::string admission);
	std::vector<Doctor> getAllDoctors();
	std::vector<Patient> getAllPatients();
};

