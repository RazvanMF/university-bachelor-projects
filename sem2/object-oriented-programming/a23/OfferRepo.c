#pragma once
#define _CRTDBG_MAP_ALLOC
#include "OfferRepo.h"
#include <stdlib.h>
#include <stdio.h>
#include <string.h>


Repository* createRepository(int maxcpt)
{
	Repository* temp = malloc(sizeof(Repository));
	if (temp == NULL)
		return temp;
	temp->offers = createDynamicVector(maxcpt);
	return temp;
}

void destroyRepository(Repository* repo)
{
	destroyDynamicVector(repo->offers);
	free(repo);
}


int getSizeRepository(Repository* repo)
{
	return getDynamicVector_size(repo->offers);
}

int addToRepository(Repository* repo, Offer* offer)
{
	//adds inside the repository a VALID offer, by adding it to the dynamic vector inside
	//Input: address to repository, address to offer
	//Output: return code (0 if successfully added, != 0 otherwise)
	Offer* all_offers = getDynamicVector_elements(repo->offers);
	for (int i = 0; i < getDynamicVector_size(repo->offers); i++) {
		if (strcmp(getDestination(&all_offers[i]), offer->destination) == 0 && strcmp(getDepartureDate(&all_offers[i]), offer->departure_date) == 0) {
			return -1;
		}
	}
	return addToDynamicVector(repo->offers, offer);
}

int deleteFromRepository(Repository *repo, Offer* offer)
{
	//deletes an offer from the repository, by going through all offers inside and finding the position of the searched one to delete.
	//afterwards, it's deleted from the dynamic vector inside
	//Input: address to repository, address to offer
	//Output: return code (0 if successfully deleted, != 0 otherwise)

	Offer* all_offers = getDynamicVector_elements(repo->offers);
	int loc = -1;
	for (int i = getDynamicVector_size(repo->offers) - 1; i >= 0; i--) {
		if (strcmp(getDestination(&all_offers[i]), offer->destination) == 0 && strcmp(getDepartureDate(&all_offers[i]), offer->departure_date) == 0) {
			loc = i;
			break;
		}
	}

	if (loc != -1)
		return deleteFromDynamicVector(repo->offers, loc);
	else
		return -1;
}

int updateIntoRepository(Repository* repo, Offer* old_offer, Offer* new_offer)
{
	//updates an offer by searching for the old one inside the list, deleting it, then placing on its position the new one (the second part is done 
	//by the dynamic vector)
	//Input: address to repository, address to old offer, address to new offer
	//Output: return code (0 if successfully added, != 0 otherwise)

	Offer* all_offers = getDynamicVector_elements(repo->offers);
	int loc = -1;
	for (int i = getDynamicVector_size(repo->offers) - 1; i >= 0; i--) {
		if (strcmp(getDestination(&all_offers[i]), old_offer->destination) == 0 && strcmp(getDepartureDate(&all_offers[i]), old_offer->departure_date) == 0) {
			loc = i;
			break;
		}
	}

	if (loc != -1)
		return updateFromDynamicVector(repo->offers, loc, new_offer);
	else
		return -1;
}

Offer* findInsideRepository(Repository* repo, char* destination, char* departure_date)
{
	//searches for an offer inside the repo. returns NULL if not found
	//Input: address to repository, char array for destination, char array for departure date
	//Output: address for found Offer or NULL if the offer is not found inside
	Offer* all_offers = getDynamicVector_elements(repo->offers);
	int loc = -1;
	for (int i = getDynamicVector_size(repo->offers) - 1; i >= 0; i--) {
		if (strcmp(getDestination(&all_offers[i]), destination) == 0 && strcmp(getDepartureDate(&all_offers[i]), departure_date) == 0) {
			return &(all_offers[i]);
		}
	}
	return NULL;
}

int lengthRepository(Repository* repo)
{
	return getDynamicVector_size(repo->offers);
}

Offer* elementsRepository(Repository* repo)
{
	return getDynamicVector_elements(repo->offers);
}

void Initialization(Repository* repo) {
	Offer offer1 = createOffer("seaside", "Caen", "16/03/2020", 9327);
	Offer offer2 = createOffer("mountain", "Havana", "01/01/2072", 1994);
	Offer offer3 = createOffer("city break", "Varna", "11/11/1444", 3212);
	Offer offer4 = createOffer("seaside", "Alicante", "03/01/1980", 2433);
	Offer offer5 = createOffer("mountain", "Venetia de Jos", "21/05/1889", 1);
	Offer offer6 = createOffer("city break", "Istanbul", "29/05/1453", 1920);
	Offer offer7 = createOffer("seaside", "Nuuk", "08/05/1999", 4230);
	Offer offer8 = createOffer("mountain", "Olympus Mons", "01/01/2320", 23134);
	Offer offer9 = createOffer("city break", "New York", "01/06/2008", 1191);
	Offer offer10 = createOffer("seaside", "Athos", "12/12/1780", 6249);

	addToRepository(repo, &offer1);
	addToRepository(repo, &offer2);
	addToRepository(repo, &offer3);
	addToRepository(repo, &offer4);
	addToRepository(repo, &offer5);
	addToRepository(repo, &offer6);
	addToRepository(repo, &offer7);
	addToRepository(repo, &offer8);
	addToRepository(repo, &offer9);
	addToRepository(repo, &offer10);
}
