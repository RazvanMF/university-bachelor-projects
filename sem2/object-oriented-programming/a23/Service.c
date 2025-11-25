#define _CRT_SECURE_NO_WARNINGS
#define _CRTDBG_MAP_ALLOC
#pragma once

#include "Service.h"
#include "OfferRepo.h"
#include "Offer.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

Service createService(Repository* repo)
{
	//Creates the service
	Service serv;
	serv.repository = repo;
	Initialization(serv.repository);

	serv.undos = (PerformedOperation*)malloc(sizeof(PerformedOperation) * 100);
	serv.redos = (PerformedOperation*)malloc(sizeof(PerformedOperation) * 100);
	serv.undo_index = 0; serv.redo_index = 0;

	return serv;
}

void destroyService(Service* serv)
{
	//Destroys the service
	free(serv);
}

#pragma region A-requirements

int addToRepo_SERV(Service* serv, char* type, char* destination, char* departure_date, int price)
{
	//Will add to the repository inside the service the offer made up of all the parameters given, IF they are valid
	//Input: address to service, char array for type, char array for destination, char array for departure date, int for price
	//Output: return code (0 is success, != 0 is failure)

	if (!(strcmp(type, "seaside") == 0 || strcmp(type, "mountain") == 0 || strcmp(type, "city break") == 0)) 
	{
		return -2;
	}

	int curr_tkn = 0;
	char* dst_cpy, *tkn;
	dst_cpy = (char*)malloc(sizeof(char) * (strlen(departure_date) + 2));
	if (dst_cpy != NULL) {
		memset(dst_cpy, 0, strlen(departure_date) + 2);
		strcpy(dst_cpy, departure_date);
		dst_cpy[strlen(departure_date)] = "/"; dst_cpy[strlen(departure_date) + 1] = "\0";
	}
	else
		return -1;
	tkn = strtok(dst_cpy, "/");
	while (tkn) {
		if (atoi(tkn) / (curr_tkn <= 1 ? 100 : 10000) != 0) {
			free(dst_cpy);
			return -2;
		}

		if (curr_tkn == 0 && atoi(tkn) > 31) {
			free(dst_cpy);
			return -2;
		}
		if (curr_tkn == 1 && atoi(tkn) > 12) {
			free(dst_cpy);
			return -2;
		}

		curr_tkn += 1;
		tkn = strtok(NULL, "/");
	}
	if (curr_tkn != 3)
		return -2;
	free(dst_cpy);

	if (price < 0)
		return -2;

	Offer offer_add = createOffer(type, destination, departure_date, price);
	int retval_comm = addToRepository(serv->repository, &offer_add);

	if (retval_comm == 0) {
		PerformedOperation new_op;
		new_op.op = '+';
		new_op.new_offer = createOffer(offer_add.type, offer_add.destination, offer_add.departure_date, offer_add.price);
		new_op.old_offer = createOffer("-", "-", "-", 0);
		serv->undos[serv->undo_index++] = new_op;
	}
	return retval_comm;
}

int deleteFromRepo_SERV(Service* serv, char* destination, char* departure_date)
{
	//Finds an offer in the repository, based on its destination and departure date, and deletes it, IF it exists
	//Input: address to service, char array for destination, char array for departure date
	//Output: return code (0 is success, != 0 is failure)

	Offer* offer_delete = findInsideRepository(serv->repository, destination, departure_date);
	if (offer_delete == NULL) {
		return -1;
	}

	PerformedOperation new_op;
	new_op.op = '-';
	new_op.new_offer = createOffer(offer_delete->type, offer_delete->destination, offer_delete->departure_date, offer_delete->price);
	new_op.old_offer = createOffer("-", "-", "-", 0);

	int retval_comm = deleteFromRepository(serv->repository, offer_delete);
	if (retval_comm == 0) {
		serv->undos[serv->undo_index++] = new_op;
	}
	return retval_comm;
}

int updateIntoRepo_SERV(Service* serv, char* old_destination, char* old_departure_date, char* new_type, char* new_destination, char* new_departure_date, int new_price)
{
	//Updates an offer, found inside the repo based on its destination and departure (IF it exists), and modifies all possible data about it, by
	//creating a new offer IF the given parameters are valid
	//Input: address to service, char array for old destination, char array for old departure date, char array for new type, char array for new destination, char array for new departure date, int for new price
	//Output: return code (0 is success, != 0 is failure)

	Offer* old_offer = findInsideRepository(serv->repository, old_destination, old_departure_date);
	if (old_offer == NULL) {
		return -3;
	}

	if (!(strcmp(new_type, "seaside") == 0 || strcmp(new_type, "mountain") == 0 || strcmp(new_type, "city break") == 0))
	{
		return -2;
	}
	int curr_tkn = 0;
	char* dst_cpy, * tkn;
	dst_cpy = (char*)malloc(sizeof(char) * (strlen(new_departure_date) + 2));
	if (dst_cpy != NULL) {
		memset(dst_cpy, 0, strlen(new_departure_date) + 2);
		strcpy(dst_cpy, new_departure_date);
		dst_cpy[strlen(new_departure_date)] = "/"; dst_cpy[strlen(new_departure_date) + 1] = "\0";
	}
	else
		return -1;
	tkn = strtok(dst_cpy, "/");
	while (tkn) {
		if (atoi(tkn) / (curr_tkn <= 1 ? 100 : 10000) != 0) {
			return -2;
		}

		if (curr_tkn == 0 && atoi(tkn) > 31)
			return -2;
		if (curr_tkn == 1 && atoi(tkn) > 12)
			return -2;

		curr_tkn += 1;
		tkn = strtok(NULL, "/");
	}
	if (curr_tkn != 3)
		return -2;
	free(dst_cpy);

	if (new_price < 0)
		return -2;


	Offer new_offer = createOffer(new_type, new_destination, new_departure_date, new_price);

	PerformedOperation new_op;
	if (old_offer != NULL) {
		new_op.op = '*';
		new_op.new_offer = createOffer(new_type, new_destination, new_departure_date, new_price);
		new_op.old_offer = createOffer(old_offer->type, old_offer->destination, old_offer->departure_date, old_offer->price);
	}

	int retval_comm = updateIntoRepository(serv->repository, old_offer, &new_offer);
	if (retval_comm == 0) {
		serv->undos[serv->undo_index++] = new_op;
	}
}
#pragma endregion

#pragma region B-requirements

int getRepoLength_SERV(Service* serv)
{
	return lengthRepository(serv->repository);
}

Offer* getRepoElements_SERV(Service* serv)
{
	return elementsRepository(serv->repository);
}

Offer* getSpecificOffers(Service* serv, char* substring)
{
	//Based on a given substring, this will return an array of offers made up of all offers that contain said substring inside the destination
	//Input: address to service, char array for substring
	//Output: an array of offers that meet the requirements

	int original_size = getRepoLength_SERV(serv);
	Offer* originals = getRepoElements_SERV(serv);

	int elems_subs = 0;
	for (int i = 0; i < original_size; i++) {
		if (strstr(originals[i].destination, substring) != NULL) {
			elems_subs += 1;
		}
	}

	Offer* specific = (Offer*)malloc(elems_subs * sizeof(Offer));
	int cnt = 0;
	for (int i = 0; i < original_size; i++) {
		if (strstr(originals[i].destination, substring) != NULL) {
			specific[cnt++] = originals[i];
		}
	}

	return specific;
}

int getSpecificOffers_Size(Service* serv, char* substring)
{
	int original_size = getRepoLength_SERV(serv);
	Offer* originals = getRepoElements_SERV(serv);

	int elems_subs = 0;
	for (int i = 0; i < original_size; i++) {
		if (strstr(originals[i].destination, substring) != NULL) {
			elems_subs += 1;
		}
	}
	return elems_subs;
}


Offer* createSortedArrayCopy(Service* serv, Offer* original, int original_size) {
	//based on an array of offers, this will return its sorted copy
	//Input: address to service, offer array of originals, int for size of offer array
	//Output: an ascending sorted array of offers, based on price

	Offer* copy;
	copy = malloc(original_size * sizeof(Offer));
	for (int i = 0; i < original_size; i++) {
		copy[i] = original[i];
	}

	int sorted = 0;
	while (!sorted) {
		sorted = 1;
		for (int i = 0; i < original_size - 1; i++) {
			if (copy[i].price > copy[i + 1].price) {
				Offer temp = copy[i];
				copy[i] = copy[i+1];
				copy[i + 1] = temp;
				sorted = 0;
			}
		}
	}

	return copy;
}
#pragma endregion

#pragma region C-requirements

int performDateComparison(char* date, char* after_des_date) {
	//compares 2 dates, by splitting the strings and checking the day, month and year for each of them
	//Input: char array for date, char array for the second date
	//Output: 0 if the second date is bigger than the first one, 1 otherwise

	int day_std = 0, month_std = 0, year_std = 0;
	int day_after = 0, month_after = 0, year_after = 0;
	int cnt = 0;

	char* p1, * p2;

	cnt = 0;
	p1 = strtok(date, "/");
	while (p1) {
		if (cnt == 0)
			day_std = atoi(p1);
		else if (cnt == 1)
			month_std = atoi(p1);
		else if (cnt == 2)
			year_std = atoi(p1);

		p1 = strtok(NULL, "/");
		cnt++;
	}
	cnt = 0;
	p2 = strtok(after_des_date, "/");
	while (p2) {
		if (cnt == 0)
			day_after = atoi(p2);
		else if (cnt == 1)
			month_after = atoi(p2);
		else if (cnt == 2)
			year_after = atoi(p2);

		p2 = strtok(NULL, "/");
		cnt++;
	}

	//printf("%d, %d, %d\n%d, %d, %d\n\n", day_std, month_std, year_std, day_after, month_after, year_after);

	if (year_after < year_std)
		return 1;
	else if (year_after > year_std)
		return 0;

	if (year_after == year_std && month_after < month_std)
		return 1;
	else if (month_after > month_std)
		return 0;

	if (year_after == year_std && month_after == month_std && day_after < day_std)
		return 1;
	else
		return 0;

}

Offer* performFiltering(Service* serv, char* desired_type, char* after_date, int *size) {
	//based on a desired type (seaside / mountain / city break) and a given date (formatted dd/mm/yyyy), this will return an array of offers composed
	//of offers that have the desired type (the first operation) and that happen after the given date (second operation).
	//Input: address to service, char array for the desired type, char array for the date, pointer to integer address for size (the value that's pointed to will be modified)
	//Output: an array of offers that meet the specified requirements (1 - they are of desired type, 2 - they are after the given date)

	//1. desired type
	Offer* originals, *filtered_1stbatch, *filtered_2ndbatch;
	int original_size, batch_1stsize = 0, batch_2ndsize = 0, cnt_1 = 0, cnt_2 = 0;
	originals = elementsRepository(serv->repository);
	original_size = lengthRepository(serv->repository);

	for (int i = 0; i < original_size; i++) {
		if (strcmp(originals[i].type, desired_type) == 0) {
			batch_1stsize += 1;
		}
	}

	filtered_1stbatch = (Offer*)malloc(sizeof(Offer) * batch_1stsize);
	for (int i = 0; i < original_size; i++) {
		if (strcmp(originals[i].type, desired_type) == 0) {
			filtered_1stbatch[cnt_1++] = originals[i];
		}
	}

	//*size = batch_1stsize;
	//return filtered_1stbatch;

	//2. after date X
	filtered_2ndbatch = (Offer*)malloc(sizeof(Offer) * batch_1stsize);
	for (int i = 0; i < batch_1stsize; i++) {
		char date_copy[16], after_date_copy[16];
		strcpy(date_copy, filtered_1stbatch[i].departure_date);
		strcpy(after_date_copy, after_date);
		date_copy[strlen(date_copy) + 1] = '\0'; date_copy[strlen(date_copy)] = '/';
		after_date_copy[strlen(after_date_copy) + 1] = '\0'; after_date_copy[strlen(after_date_copy)] = '/';

		int retval_datecomparison = performDateComparison(date_copy, after_date_copy);
		if (retval_datecomparison == 1) {
			batch_2ndsize += 1;
			filtered_2ndbatch[cnt_2++] = filtered_1stbatch[i];
		}
	}

	*size = batch_2ndsize;
	free(filtered_1stbatch);
	return filtered_2ndbatch;
}

#pragma endregion

#pragma region D-requirements
void performUndoOperation(Service* serv) {
	// goes inside the undo vector of operation and performs the reverse of the last action (e.g. for an added offer, its undo will result in deletion)
	//Input: address to service (the undo vector is already inside)
	//Output: nothing

	if (serv->undo_index - 1 < 0)
		return;

	PerformedOperation last_op = serv->undos[(serv->undo_index) - 1];
	serv->undo_index--;

	if (last_op.op == '+') {
		deleteFromRepository(serv->repository, &last_op.new_offer);
		
		PerformedOperation undone;
		undone.op = '-';
		undone.new_offer = createOffer(last_op.new_offer.type, last_op.new_offer.destination, last_op.new_offer.departure_date, last_op.new_offer.price);
		undone.old_offer = createOffer("-", "-", "-", 0);

		serv->redos[serv->redo_index++] = undone;
	}
	else if (last_op.op == '-') {
		Offer copy_in_aether = createOffer(last_op.new_offer.type, last_op.new_offer.destination, last_op.new_offer.departure_date, last_op.new_offer.price);
		addToRepository(serv->repository, &copy_in_aether);

		PerformedOperation undone;
		undone.op = '+';
		undone.new_offer = createOffer(last_op.new_offer.type, last_op.new_offer.destination, last_op.new_offer.departure_date, last_op.new_offer.price);
		undone.old_offer = createOffer("-", "-", "-", 0);

		serv->redos[serv->redo_index++] = undone;
	}
	else if (last_op.op == '*') {
		Offer copy_in_aether = createOffer(last_op.old_offer.type, last_op.old_offer.destination, last_op.old_offer.departure_date, last_op.old_offer.price);
		updateIntoRepository(serv->repository, &(last_op.new_offer), &copy_in_aether);

		PerformedOperation undone;
		undone.op = '*';
		undone.new_offer = createOffer(last_op.new_offer.type, last_op.new_offer.destination, last_op.new_offer.departure_date, last_op.new_offer.price);
		undone.old_offer = createOffer(last_op.old_offer.type, last_op.old_offer.destination, last_op.old_offer.departure_date, last_op.old_offer.price);

		serv->redos[serv->redo_index++] = undone;
	}

	destroyOffer(&last_op.new_offer); destroyOffer(&last_op.old_offer);
}

void performRedoOperation(Service* serv) {
	//goes inside the redo vector of operations and performs the reverse of the last undo function. only valid after undoing an operation.
	//Input: address to service (the redo vector is already inside)
	//Output: nothing

	if (serv->redo_index - 1 < 0)
		return;

	PerformedOperation last_op = serv->redos[(serv->redo_index) - 1];
	serv->redo_index--;

	if (last_op.op == '+') {
		deleteFromRepository(serv->repository, &last_op.new_offer);

		PerformedOperation undone;
		undone.op = '-';
		undone.new_offer = createOffer(last_op.new_offer.type, last_op.new_offer.destination, last_op.new_offer.departure_date, last_op.new_offer.price);
		undone.old_offer = createOffer("-", "-", "-", 0);

		serv->undos[serv->undo_index++] = undone;
	}
	else if (last_op.op == '-') {
		Offer copy_in_aether = createOffer(last_op.new_offer.type, last_op.new_offer.destination, last_op.new_offer.departure_date, last_op.new_offer.price);
		addToRepository(serv->repository, &copy_in_aether);

		PerformedOperation undone;
		undone.op = '+';
		undone.new_offer = createOffer(last_op.new_offer.type, last_op.new_offer.destination, last_op.new_offer.departure_date, last_op.new_offer.price);
		undone.old_offer = createOffer("-", "-", "-", 0);

		serv->undos[serv->undo_index++] = undone;
	}
	else if (last_op.op == '*') {
		Offer copy_in_aether = createOffer(last_op.new_offer.type, last_op.new_offer.destination, last_op.new_offer.departure_date, last_op.new_offer.price);
		updateIntoRepository(serv->repository, &(last_op.old_offer), &copy_in_aether);

		PerformedOperation undone;
		undone.op = '*';
		undone.new_offer = createOffer(last_op.new_offer.type, last_op.new_offer.destination, last_op.new_offer.departure_date, last_op.new_offer.price);
		undone.old_offer = createOffer(last_op.old_offer.type, last_op.old_offer.destination, last_op.old_offer.departure_date, last_op.old_offer.price);

		serv->undos[serv->undo_index++] = undone;
	}

	destroyOffer(&last_op.new_offer); destroyOffer(&last_op.old_offer);
}

#pragma endregion

#pragma region EXTRA-requirements
Offer* performFilteringPrice(Service* serv, int pricerange, int* size) {
	//1. desired type
	Offer* originals, * filtered_1stbatch;
	int original_size, batch_1stsize = 0, cnt_1 = 0;
	originals = elementsRepository(serv->repository);
	original_size = lengthRepository(serv->repository);

	for (int i = 0; i < original_size; i++) {
		if (originals[i].price <= pricerange) {
			batch_1stsize += 1;
		}
	}

	filtered_1stbatch = (Offer*)malloc(sizeof(Offer) * batch_1stsize);
	for (int i = 0; i < original_size; i++) {
		if (originals[i].price <= pricerange) {
			filtered_1stbatch[cnt_1++] = originals[i];
		}
	}

	*size = batch_1stsize;
	return filtered_1stbatch;
}

Offer* createSortedArrayCopyDescending(Service* serv, Offer* original, int original_size)
{
	Offer* copy;
	copy = malloc(original_size * sizeof(Offer));
	for (int i = 0; i < original_size; i++) {
		copy[i] = original[i];
	}

	int sorted = 0;
	while (!sorted) {
		sorted = 1;
		for (int i = 0; i < original_size - 1; i++) {
			if (copy[i].price < copy[i + 1].price) {
				Offer temp = copy[i];
				copy[i] = copy[i + 1];
				copy[i + 1] = temp;
				sorted = 0;
			}
		}
	}

	return copy;
}

#pragma endregion
