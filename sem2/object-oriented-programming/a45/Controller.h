#pragma once
#include "Repository.h"

class Controller {
private:
	Repository storage;

public:
	Controller();
	~Controller();

	bool ADMIN_AddTrenchCoat(int _size, std::string& _color, int _price, int _quantity, std::string& _photograph);
	bool ADMIN_DeleteTrenchCoat(int _size, std::string& _color, std::string& _photograph);
	bool ADMIN_UpdateTrenchCoat(int _old_size, std::string& _old_color, std::string& _old_photograph, 
		int _new_size, std::string& _new_color, int _new_price, int _new_quantity, std::string& _new_photograph);
	int ADMIN_FindTrenchCoat(int _size, std::string& _color, std::string& _photograph);
	TrenchCoat* ADMIN_GetAllTrenchcoats();
	int ADMIN_GetSizeOfStorage();
};