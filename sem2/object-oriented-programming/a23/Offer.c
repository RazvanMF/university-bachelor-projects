#define _CRT_SECURE_NO_WARNINGS
#define _CRTDBG_MAP_ALLOC
#pragma once
#include "Offer.h"
#include <stdlib.h>
#include <string.h>

Offer createOffer(char* tp, char* dest, char* dep_dt, int pr)
{
	Offer temp;

	temp.type = (char*)malloc(sizeof(char) * (strlen(tp) + 1));
	if (temp.type == NULL)
		return temp;
	strcpy(temp.type, tp);

	temp.destination = (char*)malloc(sizeof(char) * (strlen(dest) + 1));
	if (temp.destination == NULL)
		return temp;
	strcpy(temp.destination, dest);

	temp.departure_date = (char*)malloc(sizeof(char) * (strlen(dep_dt) + 1));
	if (temp.departure_date == NULL)
		return temp;
	strcpy(temp.departure_date, dep_dt);

	temp.price = pr;

	return temp;
}

void destroyOffer(Offer* offer)
{
	if (offer == NULL)
		return;

	free(offer->type);
	free(offer->destination);
	free(offer->departure_date);
}

char* getType(Offer* offer)
{
	if (offer == NULL)
		return NULL;
	return offer->type;
}

char* getDestination(Offer* offer)
{
	if (offer == NULL)
		return NULL;
	return offer->destination;
}

char* getDepartureDate(Offer* offer)
{
	if (offer == NULL)
		return NULL;
	return offer->departure_date;
}

char* getPrice(Offer* offer)
{
	if (offer == NULL)
		return NULL;
	return offer->price;
}

void setType(Offer* offer, char* new_type)
{
	if (offer == NULL)
		return;

	char* temp = (char*)realloc(offer->type, sizeof(char) * (strlen(new_type) + 1));
	if (temp != NULL)
		offer->type = temp;

	if (offer->type != NULL && new_type != NULL)
		strcpy(offer->type, new_type);
}

void setDestination(Offer* offer, char* new_dest)
{
	if (offer == NULL)
		return;

	char* temp = (char*)realloc(offer->destination, sizeof(char) * (strlen(new_dest) + 1));
	if (temp != NULL)
		offer->destination = temp;

	if (offer->destination != NULL && new_dest != NULL)
		strcpy(offer->destination, new_dest);
}

void setDepartureDate(Offer* offer, char* new_dep)
{
	if (offer == NULL)
		return;

	char* temp = (char*)realloc(offer->departure_date, sizeof(char) * (strlen(new_dep) + 1));
	if (temp != NULL)
		offer->departure_date = temp;

	if (offer->departure_date != NULL && new_dep != NULL)
		strcpy(offer->departure_date, new_dep);
}

void setPrice(Offer* offer, int new_price)
{
	if (offer == NULL)
		return;
	if (new_price <= 0)
		return;
	offer->price = new_price;
}
