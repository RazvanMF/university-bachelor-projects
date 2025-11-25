#pragma once
#include "OfferRepo.h"

typedef struct {
	char op;
	Offer old_offer;
	Offer new_offer;
}PerformedOperation;

typedef struct {
	Repository* repository;
	PerformedOperation* undos, *redos;
	int undo_index, redo_index;
}Service;

Service createService(Repository* repo);
void destroyService(Service* serv);
int addToRepo_SERV(Service* serv, char* type, char* destination, char* departure_date, int price);
int deleteFromRepo_SERV(Service* serv, char* destination, char* departure_date);
int updateIntoRepo_SERV(Service* serv, char* old_destination, char* old_departure_date,
	char* new_type, char* new_destination, char* new_departure_date, int new_price);

int getRepoLength_SERV(Service* serv);
Offer* getRepoElements_SERV(Service* serv);
Offer* createSortedArrayCopy(Service* serv, Offer* original, int original_size);

Offer* getSpecificOffers(Service* serv, char* substring);
int getSpecificOffers_Size(Service* serv, char* substring);

Offer* performFiltering(Service* serv, char* desired_type, char* after_date, int *size);


void performUndoOperation(Service* serv);
void performRedoOperation(Service* serv);

Offer* performFilteringPrice(Service* serv, int pricerange, int* size);
Offer* createSortedArrayCopyDescending(Service* serv, Offer* original, int original_size);



