#pragma once

#include <string>
#include <vector>
#include <time.h>
#include <sstream>
class Doctor
{
private:
	std::string name, specialization;
public:
	Doctor(std::string _name = "", std::string _specialization = "") : name{_name}, specialization{_specialization} {}
	std::string getName();
	std::string getSpecialization();
};

class Patient
{
private:
	std::string name, diagnosis, specialization, doctor, admission;

public:
	std::string rev_admission;
	Patient(std::string _name = "", std::string _diagnosis = "", std::string _specialization = "",
		std::string _doctor = "", std::string _admission = "") : name{_name}, diagnosis{_diagnosis}, specialization{ _specialization }, 
		doctor{ _doctor }, admission{ _admission } 
	{
		std::string date_copy{ admission };
		std::stringstream date_stream{ date_copy };
		std::vector<std::string> tokens;
		while (!date_stream.eof()) {
			std::string tkn;
			std::getline(date_stream, tkn, '/');
			tokens.push_back(tkn);
		}
		rev_admission = (tokens[2] + "/" + tokens[1] + "/" + tokens[0]);
	}
	std::string getName();
	std::string getDiagnosis();
	std::string getSpecialization();
	std::string getDoctor();
	std::string getAdmission();
};

