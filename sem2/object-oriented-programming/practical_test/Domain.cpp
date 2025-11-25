#include "Domain.h"

std::string Biologist::getName()
{
    return name;
}

std::vector<std::string>& Biologist::getBacteria()
{
    return bactr;
}

std::string Bacterium::getName()
{
    return name;
}

std::string Bacterium::getSpecies()
{
    return species;
}

int Bacterium::getSize()
{
    return size;
}

std::vector<std::string>& Bacterium::getDiseases()
{
    return dise;
}

std::string Bacterium::getFormalizedDiseases()
{
    std::string res;
    for (std::string dis : dise) {
        res += dis + ",";
    }
    res.erase(res.end() - 1);
    return res;
}

void Bacterium::setName(std::string new_name)
{
    name = new_name;
}

void Bacterium::setSpecies(std::string new_species)
{
    species = new_species;
}

void Bacterium::setSize(int new_size)
{
    size = new_size;
}
