#include "UI.h"
#include <iostream>
#include <string>
#include <stdlib.h>

#include <limits>
#include <climits>

UI::UI()
{
}

UI::~UI()
{
}

void UI::startProgram()
{
	while (true) {
		if (mode == "admin") {
			std::cout << "\n\n~~~~~~~~~~ADMINISTRATOR MENU~~~~~~~~~~" << "\n1. Add a trenchcoat to the storage." << "\n2. Delete a trenchcoat from the storage."
				<< "\n3. Update a trenchcoat into the storage." << "\n4. Display all trenchcoats from the storage." << "\n5. Exit." << "\n>";
			int adminoption;
			std::cin >> adminoption;

			if (std::cin.fail()) {
				std::cin.clear();
				std::cout << "You're making me sad :(\n";
				std::cin.ignore(std::numeric_limits<std::streamsize>::max(), '\n'); //god bless stack overflow
				continue;
			}

			switch (adminoption) {
			case 1:
				ADMIN_getUserInputAdd();
				break;
			case 2:
				ADMIN_getUserInputDelete();
				break;
			case 3:
				ADMIN_getUserInputUpdate();
				break;
			case 4:
				ADMIN_Display();
				break;
			case 5:
				return;
			}
		}
		else {
			std::cout << "\n\n----------USER MENU----------" << "\n1. Enter shopping mode slideshow." << "\n2. Check the shopping cart"
				<< "\n3. Exit." << "\n>";
			int useroption;
			std::cin >> useroption;
			if (std::cin.fail()) {
				std::cin.clear();
				std::cout << "You're making me sad :(\n";
				std::cin.ignore(std::numeric_limits<std::streamsize>::max(), '\n');
				continue;
			}

			switch (useroption) {
			case 1:
				USER_enterSlideshow();
				break;
			case 2:
				USER_checkShoppingList();
				break;
			case 3:
				return;
			}
		}
	}
}

void UI::Entrypoint()
{
	while (1) {
		system("cls");
		std::cout << "In what mode you want to use the application?\n1. Administrator\n2. User/Shopper\n3. Exit\n>";
		int option;
		std::cin >> option;

		if (std::cin.fail()) {
			std::cin.clear();
			std::cout << "Bad user >:(\n";
			std::cin.ignore(std::numeric_limits<std::streamsize>::max(), '\n'); //god bless stack overflow
			option = 3;
		}

		if (option == 3) {
			return;
		}
		
		this->mode = (option == 1) ? "admin" : "user";
		startProgram();
	}
}

#pragma region --ADMINISTRATOR UI--
void UI::ADMIN_getUserInputAdd()
{
	int size, price, quantity;
	std::string color, photo;
	bool retval;

	std::cout << "What size should this new trenchcoat have? \n>"; std::cin >> size;
	if (std::cin.fail())
		goto failed_cin_add;

	std::cout << "How about its color? \n>"; std::cin >> color;
	if (std::cin.fail())
		goto failed_cin_add;
	for (int i = 0; i < color.size(); i++)
		if (color[i] >= 0 && color[i] <= 9)
			goto failed_cin_add;

	std::cout << "How much should this trenchcoat cost? \n>"; std::cin >> price;
	if (std::cin.fail())
		goto failed_cin_add;

	std::cout << "How many should we order and import? \n>"; std::cin >> quantity;
	if (std::cin.fail())
		goto failed_cin_add;

	std::cout << "May we get a link to a photograph of said trenchcoat, please?\n(Entering 'empty' will automatically generate a valid site)\n(should be formatted as trenchcoats.com/colorsize)\n>"; std::cin >> photo;
	if (std::cin.fail())
		goto failed_cin_add;

	if (photo == "empty") {
		photo = "trenchcoats.com/" + color + std::to_string(size);
	}

	retval = this->application.ADMIN_AddTrenchCoat(size, color, price, quantity, photo);
	if (retval == false) {
		std::cout << "\nThe operation could not be completed. Either the given parameters are incorrect, or the trenchcoat already exists inside the storage.\n";
		return;
	}
	else {
		std::cout << "\nAdd operation completed successfully.";
		return;
	}

failed_cin_add:
	std::cin.clear();
	std::cout << "Recieved input of wrong type, adding operation will halt.";
	std::cin.ignore(std::numeric_limits<std::streamsize>::max(), '\n');
	return;

}

void UI::ADMIN_getUserInputDelete()
{
	int size;
	std::string color, photo;
	bool retval;

	std::cout << "What is the size of the trenchcoat you wish to remove from the storage?\n>"; std::cin >> size;
	if (std::cin.fail())
		goto failed_cin_delete;

	std::cout << "How about its color?\n>"; std::cin >> color;
	if (std::cin.fail())
		goto failed_cin_delete;
	for (int i = 0; i < color.size(); i++)
		if (color[i] >= 0 && color[i] <= 9)
			goto failed_cin_delete;

	std::cout << "May we get a visual reference, in form of a link to a photograph, please? \n(Entering 'empty' will create the expected link)\n>"; std::cin >> photo;
	if (std::cin.fail())
		goto failed_cin_delete;
	if (photo == "empty")
		photo = "trenchcoats.com/" + color + std::to_string(size);

	retval = this->application.ADMIN_DeleteTrenchCoat(size, color, photo);
	if (retval == false) {
		std::cout << "\nThe operation could not be completed. Either the given parameters are incorrect, or the trenchcoat does not exist inside the storage.\n";
		return;
	}
	else {
		std::cout << "\nDelete operation completed successfully.";
		return;
	}

failed_cin_delete:
	std::cin.clear();
	std::cout << "Recieved input of wrong type, deleting operation will halt.";
	std::cin.ignore(std::numeric_limits<std::streamsize>::max(), '\n');
	return;
		
}

void UI::ADMIN_getUserInputUpdate()
{
	int old_size;
	std::string old_color, old_photo;

	int new_size, new_price, new_quantity;
	std::string new_color, new_photo;

	bool retval;

	std::cout << "What is the size of the trenchcoat you wish to locate and modify from the storage?\n>"; std::cin >> old_size;
	if (std::cin.fail())
		goto failed_cin_update;

	std::cout << "How about its color?\n>"; std::cin >> old_color;
	if (std::cin.fail())
		goto failed_cin_update;
	for (int i = 0; i < old_color.size(); i++)
		if (old_color[i] >= 0 && old_color[i] <= 9)
			goto failed_cin_update;

	std::cout << "May we get a visual reference, in form of a link to a photograph, please? (Entering 'empty' will create the expected link)\n>"; std::cin >> old_photo;
	if (std::cin.fail())
		goto failed_cin_update;

	if (old_photo == "empty")
		old_photo = "trenchcoats.com/" + old_color + std::to_string(old_size);

	if (this->application.ADMIN_FindTrenchCoat(old_size, old_color, old_photo) != -1) {
		std::cout << "Found the trenchcoat! Time to give it a makeover!\n";

		std::cout << "What size should this modified trenchcoat have? \n>"; std::cin >> new_size;
		if (std::cin.fail())
			goto failed_cin_update;

		std::cout << "How about its color? \n>"; std::cin >> new_color;
		if (std::cin.fail())
			goto failed_cin_update;
		for (int i = 0; i < new_color.size(); i++)
			if (new_color[i] >= 0 && new_color[i] <= 9)
				goto failed_cin_update;

		std::cout << "How much should this trenchcoat cost? \n>"; std::cin >> new_price;
		if (std::cin.fail())
			goto failed_cin_update;

		std::cout << "How many should we modify? Keep in mind that the rest will be discarded.\n>"; std::cin >> new_quantity;
		if (std::cin.fail())
			goto failed_cin_update;

		std::cout << "May we get a link to a photograph of said trenchcoat, please?\n(Entering 'empty' will automatically generate a valid site)\n>"; std::cin >> new_photo;
		if (std::cin.fail())
			goto failed_cin_update;

		if (new_photo == "empty") {
			new_photo = "trenchcoats.com/" + new_color + std::to_string(new_size);
		}

		retval = this->application.ADMIN_UpdateTrenchCoat(old_size, old_color, old_photo, new_size, new_color, new_price, new_quantity, new_photo);
		if (retval == false) {
			std::cout << "\nThe operation could not be completed. Either the given parameters are incorrect.\n";
			return;
		}
		else {
			std::cout << "\nUpdate operation completed successfully.\n";
			return;
		}

	}
	else {
		std::cout << "We're sorry, but we could not find this trenchcoat inside our storage.\n";
		return;
	}

failed_cin_update:
	std::cin.clear();
	std::cout << "Recieved input of wrong type, updating operation will halt.";
	std::cin.ignore(std::numeric_limits<std::streamsize>::max(), '\n');
	return;

}

void UI::ADMIN_Display()
{
	TrenchCoat* all_elements;
	int all_elements_size;

	all_elements = this->application.ADMIN_GetAllTrenchcoats();
	all_elements_size = this->application.ADMIN_GetSizeOfStorage();

	if (all_elements_size == 0) {
		std::cout << "We don't have any trenchcoat in the storage. We should import some!\n";
	}

	for (int i = 0; i < all_elements_size; i++) {
		std::cout << all_elements[i];
	}
}
#pragma endregion

#pragma region --USER UI--
void UI::USER_enterSlideshow() {
	system("CLS");
	TrenchCoat* storage = this->application.ADMIN_GetAllTrenchcoats();
	int storage_size = this->application.ADMIN_GetSizeOfStorage();

	int input, i = 0, threshold = 0, all_tr = 0;
	bool forwards = true;
	std::cout << "Please enter the maximum price range: "; std::cin >> threshold;
	if (std::cin.fail()) {
		std::cin.clear();
		std::cin.ignore(std::numeric_limits<std::streamsize>::max(), '\n');
		return;
	}

	if (threshold <= 0)
		threshold = INT_MAX;
	for (int i = 0; i < storage_size; i++) {
		if (storage[i].getPrice() <= threshold)
			all_tr++;
	}
	if (all_tr == 0)
		return;

	while (i < storage_size) {
		if (storage[i].getPrice() > threshold) {
			i = (forwards == true) ? i + 1 : i - 1;
			if (i == storage_size)
				i = 0;
			else if (i == -1)
				i = storage_size - 1;
			continue;
		}
		std::cout << storage[i];
		std::string linkpic = "C:\\Users\\Razvan\\source\\repos\\proper_trench_coats\\proper_trench_coats\\pictures\\", 
			ph = storage[i].getColor() + std::to_string(storage[i].getSize()) + ".jpg";
		std::string linkurl = "https://www." + storage[i].getPhotograph();

		system(std::string("start " + linkurl).c_str());
		//system(std::string("taskkill /f /im PhotosApp.exe > nul 2>nul").c_str());
		//system(std::string("start " + linkpic + ph).c_str());
		//system(std::string("start " + linkpic + "lmao.mp3").c_str());
		std::cout << "\n1. Next" << "\n2. Previous" << "\n3. Add to shopping cart" << "\n4. Exit" << "\n>";

		std::cin >> input;
		if (std::cin.fail()) {
			std::cin.clear();
			std::cin.ignore(std::numeric_limits<std::streamsize>::max(), '\n');
			system("CLS");
			std::cout << "Please play by the rules!\n\n";
			continue;
		}

		switch (input) {
		case 1:
			i++;
			if (i == storage_size)
				i = 0;
			forwards = true;
			break;
		case 2:
			i--;
			if (i == -1)
				i = storage_size - 1;
			forwards = false;
			break;
		case 3:
			while (getchar() != '\n');
			system("cls");
			if (storage[i].getQuantity() > 0) {
				char enterpress;
				std::cout << "This trenchcoat has been successfully added to the shopping cart.\nPress enter to continue...\n";
				std::cin.get(enterpress);

				storage[i].setQuantity(storage[i].getQuantity() - 1);

				std::string color = storage[i].getColor(), photo = storage[i].getPhotograph();
				TrenchCoat new_trenchcoat{ storage[i].getSize(), color, storage[i].getPrice(), storage[i].getQuantity(), photo };
				this->shopping_list_user += new_trenchcoat;
			}
			else {
				char enterpress;
				std::cout << "This trenchcoat is not in stock anymore. We'll contact the administrator.\nPress enter to continue...\n";
				std::cin.get(enterpress);
			}
			break;
		case 4:
			i = storage_size;
			break;
		}
		system("cls");
	}
}

void UI::USER_checkShoppingList() {
	system("cls");
	
	std::cout << "SHOPPING LIST:\n";
	TrenchCoat* displayer = this->shopping_list_user.elements();
	int length_list = this->shopping_list_user.length(), price = 0;
	
	for (int i = 0; i < length_list; i++) {
		std::cout << i + 1 << ": trenchcoat size " << displayer[i].getSize() << ", " << displayer[i].getColor() << ". Costs "
			<< displayer[i].getPrice() << ", and can be seen at https://www." << displayer[i].getPhotograph() << "\n";
		price += displayer[i].getPrice();
	}

	std::cout << "\nYou have " << length_list << " trenchcoats in the shopping list, and the total price for these is " << price;

	std::cout << "\n\nWhat to do next?" << "\n1. Buy everything.\n2. Empty cart.\n(These 2 do the same thing. That's the illusion of choice)\n3. Exit." << "\n>";
	int choice;
	std::cin >> choice;

	if (std::cin.fail()) {
		std::cin.clear();
		std::cout << "You're making me sad :(";
		std::cin.ignore(std::numeric_limits<std::streamsize>::max(), '\n');
		choice = 3;
	}

	switch (choice) {
	case 1:
		this->shopping_list_user.empty();
		break;
	case 2:
		this->shopping_list_user.empty();
		break;
	case 3:
		break;
	}

	system("cls");
}
