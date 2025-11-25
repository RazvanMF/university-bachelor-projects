#pragma once
#define _CRT_SECURE_NO_WARNINGS
#define _CRTDBG_MAP_ALLOC

#include "UI.h"
#include "Service.h"

#include <stdlib.h>
#include <stdio.h>

UI createUI(Service* service)
{
	UI u;
	u.serv = *service;
	return u;
}

void destroyUI(UI* ui)
{
	free(ui);
}

void displayMenu()
{
	printf("%s\n", "----------MENU----------");
	printf("%s\n", "1. Add offer into the repository.");
	printf("%s\n", "2. Delete offer from the repository.");
	printf("%s\n", "3. Update offer from the repository.");
	printf("%s\n", "4. Display all offers whose destinations contain a given string (if the string is empty, all destinations are considered), sorted ascending by price.");
	printf("%s\n", "5. Display all offers of a given type, having their departure after a given date.");
	printf("%s\n", "6. Undo last operation.");
	printf("%s\n", "7. Redo last operation.");
	printf("%s\n", "8. Exit.");

	printf("\n%s\n", "----------EXTRAS----------");
	printf("%s\n", "9. Display all offers that have a price smaller than a given price.");
	printf("%s\n", "10. Display all offers whose destinations contain a given string(if the string is empty, all destinations are considered), sorted descending by price.");
}

void getUserInput_Add(Service* service)
{
	int retval_scanf;

	char type[16], destination[32], departure_date[16];
	int price;

	printf("%s", "Please insert the type of offer (ONLY OUT OF THESE 3: seaside, mountain or city break): ");
	gets(type);

	printf("%s", "Please insert the offer's destination: ");
	gets(destination);

	printf("%s", "Please insert the offer's departure date (formatted dd/mm/yyyy): ");
	gets(departure_date);

	printf("%s", "Please insert the offer's price: ");
	retval_scanf = scanf("%d", &price);

	int retval_add = addToRepo_SERV(service, type, destination, departure_date, price);
	if (retval_add != 0) {
		printf("Error has occured.\n");
		if (retval_add == -1)
			printf("Offer already inside repository.\n");
		else if (retval_add == -2)
			printf("One of the given parameters is invalid.\n");
		else
			printf("Something went wrong.\n");
	}
	else {
		printf("Add operation completed successfully.\n");
		//free redo, since we've deleted a new element
		service->redo_index = 0;
	}
}

void getUserInput_Delete(Service* service)
{
	char destination[32], departure_date[16];

	printf("%s", "Please insert the destination for the offer you wish to delete: ");
	gets(destination);

	printf("%s", "Please insert the departure date for the offer you wish to delete (formatted dd/mm/yyyy): ");
	gets(departure_date);

	int retval_comm = deleteFromRepo_SERV(service, destination, departure_date);
	if (retval_comm != 0) {
		printf("Error has occured.\n");
		if (retval_comm == -1)
			printf("Given offer not found in repository.\n");
		else
			printf("Something went wrong.\n");
	}
	else if (retval_comm == 0) {
		printf("Delete operation completed successfully.\n");
		//free redo, since we've deleted a new element
		service->redo_index = 0;
	}
}

void getUserInput_Update(Service* service)
{
	int retval_scanf;

	char old_destination[32], old_departure_date[16];
	char new_type[16], new_destination[32], new_departure_date[16];
	int new_price;

	printf("%s", "Please insert the destination for the offer you wish to update: ");
	gets(old_destination);

	printf("%s", "Please insert the departure date for the offer you wish to update (formatted dd/mm/yyyy): ");
	gets(old_departure_date);

	printf("%s", "Please insert the offer's new type (ONLY OUT OF THESE 3: seaside, mountain or city break): ");
	gets(new_type);

	printf("%s", "Please insert the offer's new destination: ");
	gets(new_destination);

	printf("%s", "Please insert the offer's departure date (formatted dd/mm/yyyy): ");
	gets(new_departure_date);

	printf("%s", "Please insert the offer's price: ");
	retval_scanf = scanf("%d", &new_price);

	int retval_comm = updateIntoRepo_SERV(service, old_destination, old_departure_date, new_type, new_destination, new_departure_date, new_price);
	if (retval_comm != 0) {
		printf("Error has occured.\n");
		if (retval_comm == -1)
			printf("Something went wrong when allocating memory, or the given offer could'nt be updated.\n");
		else if (retval_comm == -2)
			printf("One of the given parameters is invalid.\n");
		else if (retval_comm == -3)
			printf("No such offer found within the repository.\n");
		else
			printf("Something went wrong.\n");
	}
	else if (retval_comm == 0) {
		printf("Update operation completed successfully.\n");
		//free redo, since we've deleted a new element
		service->redo_index = 0;
	}
}

void printEntries(Service* service, Offer* offers, int size) {
	for (int i = 0; i < size; i++) {
		printf("%s|%s|%s|%d\n", (char*)getType(&offers[i]), (char*)getDestination(&offers[i]),
			(char*)getDepartureDate(&offers[i]), (int)getPrice(&offers[i]));
	}
	printf("\n\n");
}

void getUserInput_Display(Service* service)
{
	char in_string[32];
	printf("Please insert the substring (will be used for destination): ");
	gets(in_string);
	
	if (strcmp(in_string, "") == 0) {
		int size = getRepoLength_SERV(service);
		Offer* offers = getRepoElements_SERV(service);

		Offer* sorted_offers = createSortedArrayCopy(service, offers, size);

		printf("Number of offers: %d\n", size);
		printEntries(service, sorted_offers, size);

		free(sorted_offers);
	}
	else 
	{
		int spec_size = getSpecificOffers_Size(service, in_string);
		Offer* spec_offers = getSpecificOffers(service, in_string);

		Offer* sorted_spec_offers = createSortedArrayCopy(service, spec_offers, spec_size);
		printf("Number of specific offers: %d\n", spec_size);
		printEntries(service, sorted_spec_offers, spec_size);

		free(sorted_spec_offers);
		free(spec_offers);
	}
}

void getUserInput_Filter(Service* service) {
	char in_string[16], date[11];
	printf("Please insert the desired type (out of: seaside, mountain, city break): ");
	gets(in_string);

	printf("Please insert the date (formatted dd/mm/yyyy): ");
	gets(date);

	int size = 0, *sizeptr = &size;
	Offer* filtered = performFiltering(service, in_string, date, sizeptr);
	printf("Number of filtered offers: %d\n", size);
	printEntries(service, filtered, size);

	free(filtered);
}

void getUserInput_Undo(Service* service) {
	//for (int i = 0; i < service->undo_index; i++) {
	//	printf("%c || ", service->undos[i].op);
	//	printf("%s|%s|%s|%d || ", (char*)getType(&(service->undos[i].new_offer)), (char*)getDestination(&(service->undos[i].new_offer)),
	//		(char*)getDepartureDate(&(service->undos[i].new_offer)), (int)getPrice(&(service->undos[i].new_offer)));
	//	printf("%s|%s|%s|%d\n", (char*)getType(&service->undos[i].old_offer), (char*)getDestination(&service->undos[i].old_offer),
	//		(char*)getDepartureDate(&service->undos[i].old_offer), (int)getPrice(&service->undos[i].old_offer));
	//}

	if (service->undo_index > 0) {
		performUndoOperation(service);
		printf("Last performed operation was undone.\n");
	}
	else
		printf("Nothing left to undo.\n");
}

void getUserInput_Redo(Service* service) {
	//for (int i = 0; i < service->redo_index; i++) {
	//	printf("%c || ", service->redos[i].op);
	//	printf("%s|%s|%s|%d || ", (char*)getType(&(service->redos[i].new_offer)), (char*)getDestination(&(service->redos[i].new_offer)),
	//		(char*)getDepartureDate(&(service->redos[i].new_offer)), (int)getPrice(&(service->redos[i].new_offer)));
	//	printf("%s|%s|%s|%d\n", (char*)getType(&service->redos[i].old_offer), (char*)getDestination(&service->redos[i].old_offer),
	//		(char*)getDepartureDate(&service->redos[i].old_offer), (int)getPrice(&service->redos[i].old_offer));
	//}

	if (service->redo_index > 0) {
		performRedoOperation(service);
		printf("Last undone operation was redone.\n");
	}
	else
		printf("Nothing left to redo.\n");
}

void getUserInput_FilterByPrice_EXTRA(Service* service) {
	int range;
	printf("Please enter the price you wish to be the maximum: ");
	scanf("%d", &range);

	int size = 0, * sizeptr = &size;
	Offer* filtered = performFilteringPrice(service, range, sizeptr);
	printf("Number of filtered offers: %d\n", size);
	printEntries(service, filtered, size);

	free(filtered);
}

void getUserInput_DisplayDescending_EXTRA(Service* service)
{
	char in_string[32];
	printf("Please insert the substring (will be used for destination): ");
	gets(in_string);

	if (strcmp(in_string, "") == 0) {
		int size = getRepoLength_SERV(service);
		Offer* offers = getRepoElements_SERV(service);

		Offer* sorted_offers = createSortedArrayCopyDescending(service, offers, size);

		printf("Number of offers: %d\n", size);
		printEntries(service, sorted_offers, size);

		free(sorted_offers);
	}
	else
	{
		int spec_size = getSpecificOffers_Size(service, in_string);
		Offer* spec_offers = getSpecificOffers(service, in_string);

		Offer* sorted_spec_offers = createSortedArrayCopyDescending(service, spec_offers, spec_size);
		printf("Number of specific offers: %d\n", spec_size);
		printEntries(service, sorted_spec_offers, spec_size);

		free(sorted_spec_offers);
		free(spec_offers);
	}
}

void START_PROGRAM(UI *ui)
{
	while (1) {
		int option, retval;
		displayMenu();
		printf(">");
		retval = scanf("%d", &option);
		while (getchar() != '\n');

		switch (option) {
		case 1:
			getUserInput_Add(&(ui->serv));
			break;
		case 2:
			getUserInput_Delete(&(ui->serv));
			break;
		case 3:
			getUserInput_Update(&(ui->serv));
			break;
		case 4:
			getUserInput_Display(&(ui->serv));
			break;
		case 5:
			getUserInput_Filter(&(ui->serv));
			break;
		case 6:
			getUserInput_Undo(&(ui->serv));
			break;
		case 7:
			getUserInput_Redo(&(ui->serv));
			break;
		case 8:
			return;
		case 9:
			getUserInput_FilterByPrice_EXTRA(&(ui->serv));
			break;
		case 10:
			getUserInput_DisplayDescending_EXTRA(&(ui->serv));
			break;
		}
	}
}
