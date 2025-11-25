#include "Repository.h"
#include <fstream>
#include <sstream>
#include <algorithm>


void BiologistRepository::readFromFile()
{
	std::ifstream fin{};
	fin.open("biologists.txt", std::ios::in);
	while (!fin.eof()) {
		std::string line;
		std::getline(fin, line);
		std::stringstream line_tkn{ line };
		std::vector<std::string> tokens;
		while (!line_tkn.eof()) {
			std::string tok;
			std::getline(line_tkn, tok, ',');
			tokens.push_back(tok);
		}
		if (tokens.size() == 1 && tokens[0] == "")
			return;

		std::string name = tokens[0];
		tokens.erase(tokens.begin());
		Biologist new_biolog{ name, tokens };
		data.push_back(new_biolog);
	}
	fin.close();
}

void BiologistRepository::addBiologist(Biologist blg)
{
	data.push_back(blg);
}

std::vector<Biologist>& BiologistRepository::getAllData()
{
	return data;
}

void BacteriaRepository::readFromFile()
{
	std::ifstream fin{};
	fin.open("bacteria.txt", std::ios::in);
	while (!fin.eof()) {
		std::string line;
		std::getline(fin, line);
		std::stringstream line_tkn{ line };
		std::vector<std::string> tokens;
		while (!line_tkn.eof()) {
			std::string tok;
			std::getline(line_tkn, tok, ',');
			tokens.push_back(tok);
		}
		if (tokens.size() == 1 && tokens[0] == "")
			return;

		std::string name = tokens[0];
		tokens.erase(tokens.begin());
		std::string spec = tokens[0];
		tokens.erase(tokens.begin());
		int size = stoi(tokens[0]);
		tokens.erase(tokens.begin());
		Bacterium new_bacter{ name, spec, size, tokens };
		bact.push_back(new_bacter);
	}
	fin.close();
}

void BacteriaRepository::writeToFile()
{
	std::ofstream fout{};
	fout.open("bacteria.txt", std::ios::out);
	for (auto x : bact) {
		std::string to_push;
		to_push += x.getName() + ",";
		to_push += x.getSpecies() + ",";
		to_push += std::to_string(x.getSize()) + ",";
		to_push += x.getFormalizedDiseases() + "\n";
		fout << to_push;
	}
}

void BacteriaRepository::addBacteria(Bacterium bct)
{
	bact.push_back(bct);
}

std::vector<Bacterium>& BacteriaRepository::getAllData()
{
	return bact;
}
