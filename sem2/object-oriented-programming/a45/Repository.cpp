#include "Repository.h"
#include <string>

//Constructor
Repository::Repository()
{
	Initialize();
}

//Destructor
Repository::~Repository()
{
}

//Meant to add a TrenchCoat inside the repository's dynamic vector of type TrenchCoat
//(INPUT: TrenchCoat tr (element to add), OUTPUT: true/false, based on the success of the operation)
bool Repository::addToRepository(const TrenchCoat& trenchcoat_to_add)
{
	if (isInsideRepository(trenchcoat_to_add) == -1) {
		this->products += trenchcoat_to_add;
		return true;
	}
	else
		return false;
}

//Meant to delete a TrenchCoat inside the repository's dynamic vector of type TrenchCoat
//(INPUT: TrenchCoat tr (element to delete), OUTPUT: true/false, based on the success of the operation)
bool Repository::deleteFromRepository(const TrenchCoat& trenchcoat_to_delete)
{
	if (isInsideRepository(trenchcoat_to_delete) != -1) {
		this->products -= trenchcoat_to_delete;
		return true;
	}
	else
		return false;
}

//Meant to update a TrenchCoat inside the repository's dynamic vector of type TrenchCoat
//(INPUT: TrenchCoat tr_old (element to search and replace), tr_new (new element) OUTPUT: true/false, based on the success of the operation)
bool Repository::updateIntoRepository(const TrenchCoat& old_trenchcoat, const TrenchCoat& new_trenchcoat)
{
	if (isInsideRepository(old_trenchcoat) != -1) {
		this->products.update(old_trenchcoat, new_trenchcoat);
		return true;
	}
	else
		return false;
}

//Returns the length of the repository
//(INPUT: nothing, OUTPUT: int length)
int Repository::lengthRepository()
{
	return this->products.length();
}

//Returns the elements inside the dynamic vector inside the repo (to avoid having to do an iterator)
//(INPUT: nothing, OUTPUT: TrenchCoat* elements)
TrenchCoat* Repository::elementsRepository()
{
	return this->products.elements();
}

//Meant to search for a Trenchcoat inside the repo (uses the vector's find and just returns its return value) (used mostly to compare w/ -1)
//(INPUT: TrenchCoat to_find, OUTPUT: position of trenchcoat inside the vector, -1 if it does not exist)
int Repository::isInsideRepository(const TrenchCoat& trenchcoat_to_find)
{
	return this->products.find(trenchcoat_to_find);
}

//Meant to initialize the repository with 10 trenchcoats
//(INPUT: nothing, OUTPUT: nothing)
void Repository::Initialize()
{
	std::string color, photo;
	color = "lightgrey", photo = "trenchcoats.com/lightgrey12";
	TrenchCoat tr1{ 12, color, 199, 21, photo };

	color = "darkgrey", photo = "trenchcoats.com/darkgrey30";
	TrenchCoat tr2{ 30, color, 349, 19, photo };

	color = "black", photo = "trenchcoats.com/black29";
	TrenchCoat tr3{ 29, color, 129, 42, photo };

	color = "brown", photo = "trenchcoats.com/brown43";
	TrenchCoat tr4{ 43, color, 299, 21, photo };

	color = "white", photo = "trenchcoats.com/white31";
	TrenchCoat tr5{ 31, color, 129, 217, photo };

	color = "velvet", photo = "trenchcoats.com/velvet17";
	TrenchCoat tr6{ 17, color, 699, 3, photo };

	color = "red", photo = "trenchcoats.com/red19";
	TrenchCoat tr7{ 19, color, 99, 12, photo };

	color = "yellow", photo = "trenchcoats.com/yellow47";
	TrenchCoat tr8{ 47, color, 99, 10, photo };

	color = "blue", photo = "trenchcoats.com/blue89";
	TrenchCoat tr9{ 89, color, 99, 7, photo };

	color = "magenta", photo = "trenchcoats.com/magenta66";
	TrenchCoat tr10{ 66, color, 499, 3, photo };

	addToRepository(tr1); addToRepository(tr2); addToRepository(tr3); addToRepository(tr4); addToRepository(tr5);
	addToRepository(tr6); addToRepository(tr7); addToRepository(tr8); addToRepository(tr9); addToRepository(tr10);
}
