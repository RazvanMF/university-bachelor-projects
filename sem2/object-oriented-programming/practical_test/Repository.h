#pragma once
#include "Domain.h"
class BiologistRepository
{
private:
	std::vector<Biologist> data;
public:
	BiologistRepository() {
		readFromFile();
	}
	void readFromFile();
	void addBiologist(Biologist blg);
	std::vector<Biologist>& getAllData();
};

class BacteriaRepository 
{
private:
	std::vector<Bacterium> bact;
public:
	BacteriaRepository() {
		readFromFile();
	}
	void readFromFile();
	void writeToFile();
	void addBacteria(Bacterium bct);
	std::vector<Bacterium>& getAllData();
	~BacteriaRepository() {
		writeToFile();
	}
};
