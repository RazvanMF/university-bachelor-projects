#include "Controller.h"

//Constructor
Controller::Controller()
{
}

//Destructor
Controller::~Controller()
{
}

//Meant to create a trenchcoat from the parameters, if they are valid, and add them inside the repository
//(INPUT: parameters of a trenchcoat, OUTPUT: return value of addToRepository)
bool Controller::ADMIN_AddTrenchCoat(int _size, std::string& _color, int _price, int _quantity, std::string& _photograph)
{
	if (_size <= 0 || _price <= 0 || _quantity < 0)
		return false;

	//site format: trenchcoats.com/{color}{size}   (e.g. trenchcoats.com/red42)
	if (_photograph != "trenchcoats.com/" + _color + std::to_string(_size))
		return false;

	TrenchCoat to_add{ _size, _color, _price, _quantity, _photograph };
	return this->storage.addToRepository(to_add);

}

//Meant to create a generic trenchcoat from the parameters needed to search for a trenchcoat, if they are valid, and delete the corresponding element
//(INPUT: unique parameters of a trenchcoat, OUTPUT: return value of deleteFromRepository)
bool Controller::ADMIN_DeleteTrenchCoat(int _size, std::string& _color, std::string& _photograph)
{
	TrenchCoat to_delete_generic_base{ _size, _color, 0, 0, _photograph };
	return this->storage.deleteFromRepository(to_delete_generic_base);
}

//Meant to create a generic trenchcoat from the parameters needed to search the OLD trenchcoat, to create a trenchcoat from the parameters for the NEW trenchcoat
// and to perform the update operation with these two
//(INPUT: unique parameters of a trenchcoat (old), parameters of a trenchcoat (new), OUTPUT: return value of updateIntoRepository)
bool Controller::ADMIN_UpdateTrenchCoat(int _old_size, std::string& _old_color, std::string& _old_photograph, int _new_size, std::string& _new_color, int _new_price, int _new_quantity, std::string& _new_photograph)
{
	TrenchCoat old_trenchcoat_generic_base{ _old_size, _old_color, 0, 0, _old_photograph };
	TrenchCoat new_trenchcoat{ _new_size, _new_color, _new_price, _new_quantity, _new_photograph };
	return this->storage.updateIntoRepository(old_trenchcoat_generic_base, new_trenchcoat);
}

//Meant to search for a trenchcoat inside the repository
//(INPUT: unique parameters of a trenchcoat, OUTPUT: return value of isInsideRepository)
int Controller::ADMIN_FindTrenchCoat(int _size, std::string& _color, std::string& _photograph)
{
	TrenchCoat find_trenchcoat_generic_base{ _size, _color, 0, 0, _photograph };
	return this->storage.isInsideRepository(find_trenchcoat_generic_base);
}

//Returns the elements inside the dynamic vector inside the repo (to avoid having to do an iterator)
//(INPUT: nothing, OUTPUT: TrenchCoat* elements)
TrenchCoat* Controller::ADMIN_GetAllTrenchcoats()
{
	return this->storage.elementsRepository();
}

//Returns the length of the repository
//(INPUT: nothing, OUTPUT: int length)
int Controller::ADMIN_GetSizeOfStorage()
{
	return this->storage.lengthRepository();
}
