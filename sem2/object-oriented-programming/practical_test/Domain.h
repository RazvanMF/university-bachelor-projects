#pragma once
#include <string>
#include <vector>
class Biologist
{
private:
	std::string name;
	std::vector<std::string> bactr;
public:
	Biologist() {}
	Biologist(std::string _name, std::vector<std::string> _bactr) : name{ _name }, bactr{ _bactr } {}
	std::string getName();
	std::vector<std::string>& getBacteria();
};

class Bacterium
{
private:
	std::string name, species;
	int size;
	std::vector<std::string> dise;
public:
	Bacterium(std::string name, std::string species, int size, std::vector<std::string> dise) : name{ name }, species{ species }, size{ size }, dise{ dise } {}
	std::string getName();
	std::string getSpecies();
	int getSize();
	std::vector<std::string>& getDiseases();
	std::string getFormalizedDiseases();

	bool operator== (const Bacterium& other) {
		return this->name == other.name && this->species == other.species;
	}

	void setName(std::string new_name);
	void setSpecies(std::string new_species);
	void setSize(int new_size);
	//void setName(std::string new_name);
};

