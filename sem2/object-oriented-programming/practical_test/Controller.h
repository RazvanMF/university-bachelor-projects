#pragma once
#include "Repository.h"
class Controller
{
private:
	BiologistRepository* bio_repo;
	BacteriaRepository* bact_repo;
public:
	Controller(BiologistRepository* br, BacteriaRepository* bct) : bio_repo{ br }, bact_repo{ bct } {}
	void addToBactRepo(Bacterium bact);
	void addToBioRepo(Biologist bio);
	std::vector<Bacterium>& getAllBacteria();
	std::vector<Biologist>& getAllBiologists();
	std::string regularizedBacteria(Biologist bio, std::string starting_token = "");
	void createBacteriaFromTokens(std::vector<std::string> tokens);

};

