#pragma once

typedef struct {
	char* type;
	char* destination;
	char* departure_date;
	int price;
}Offer;

Offer createOffer(char* tp, char* dest, char* dep_dt, int pr);
void destroyOffer(Offer* offer);

char* getType(Offer* offer);
char* getDestination(Offer* offer);
char* getDepartureDate(Offer* offer);
char* getPrice(Offer* offer);

void setType(Offer* offer, char* new_type);
void setDestination(Offer* offer, char* new_dest);
void setDepartureDate(Offer* offer, char* new_dep);
void setPrice(Offer* offer, int new_price);
