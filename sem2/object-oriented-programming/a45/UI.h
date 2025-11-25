#pragma once
#include <string>

#include "Controller.h"
class UI {
private:
	std::string mode;
	Controller application;

	Vector<TrenchCoat> shopping_list_user;

public:
	UI();
	~UI();
	void startProgram();
	void Entrypoint();

	void ADMIN_getUserInputAdd();
	void ADMIN_getUserInputDelete();
	void ADMIN_getUserInputUpdate();
	void ADMIN_Display();

	void USER_enterSlideshow();
	void USER_checkShoppingList();
};