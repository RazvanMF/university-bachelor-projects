#include "Domain.h"

std::string Doctor::getName()
{
    return name;
}

std::string Doctor::getSpecialization()
{
    return specialization;
}

std::string Patient::getName()
{
    return name;
}

std::string Patient::getDiagnosis()
{
    return diagnosis;
}

std::string Patient::getSpecialization()
{
    return specialization;
}

std::string Patient::getDoctor()
{
    return doctor;
}

std::string Patient::getAdmission()
{
    return admission;
}
