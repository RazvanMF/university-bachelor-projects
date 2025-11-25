#pragma once
#include "Offer.h"
#include "Vector.h"

typedef struct {
	DynamicVector* offers;
}Repository;

Repository* createRepository(int maxcpt);
void destroyRepository(Repository* repo);
int getSizeRepository(Repository* repo);
int addToRepository(Repository* repo, Offer* offer);
int deleteFromRepository(Repository* repo, Offer* offer);
int updateIntoRepository(Repository* repo, Offer* old_offer, Offer* new_offer);
Offer* findInsideRepository(Repository* repo, char* destination, char* departure_date);

int lengthRepository(Repository* repo);
Offer* elementsRepository(Repository* repo);

void Initialization(Repository* repo);