#include "Controller.h"

void Controller::addToDoctorRepository(std::string name, std::string specialization)
{
	Doctor new_doctor{ name, specialization };
	doc_repo->addDoctor(new_doctor);
}
void Controller::addToPatientRepository(std::string name, std::string diagnosis, std::string specialization, std::string doctor, std::string admission)
{
	Patient new_patient{ name, diagnosis, specialization, doctor, admission };
	pat_repo->addPatient(new_patient);
}
std::vector<Doctor> Controller::getAllDoctors()
{
	return doc_repo->returnRepo();
}

std::vector<Patient> Controller::getAllPatients()
{
	return pat_repo->returnRepo();
}
