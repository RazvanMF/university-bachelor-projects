#include "Controller.h"
#include <sstream>

void Controller::addToBactRepo(Bacterium bact)
{
	bact_repo->addBacteria(bact);
}

void Controller::addToBioRepo(Biologist bio)
{
	bio_repo->addBiologist(bio);
}

std::vector<Bacterium>& Controller::getAllBacteria()
{
	return bact_repo->getAllData();
}

std::vector<Biologist>& Controller::getAllBiologists()
{
	return bio_repo->getAllData();
}

std::string Controller::regularizedBacteria(Biologist bio, std::string starting_token) {
	std::string token;
	if (starting_token == "") {
		for (auto dis : bio.getBacteria()) {
			token += (dis + "|");
		}
		token.erase(token.end() - 1);
		return token;
	}
	else {
		token = starting_token;
		return token;
	}
}

void Controller::createBacteriaFromTokens(std::vector<std::string> tokens)
{
	std::stringstream splitter{ tokens[3] };
	std::vector<std::string> diseases;
	while (!splitter.eof()) {
		std::string tok;
		std::getline(splitter, tok, ',');
		diseases.push_back(tok);
	}

	std::string name = tokens[0];
	std::string spec = tokens[1];
	int size = stoi(tokens[2]);
	Bacterium new_bacter{ name, spec, size, diseases };
	
	if (find(this->getAllBacteria().begin(), this->getAllBacteria().end(), new_bacter) == this->getAllBacteria().end())
		this->addToBactRepo(new_bacter);
	else
		throw std::runtime_error{ "already inside" };
}
