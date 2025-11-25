#pragma once

#include "Offer.h"
typedef struct {
	Offer* space;
	int size, max_capacity;
}DynamicVector;

DynamicVector* createDynamicVector(int max_capacity);
void destroyDynamicVector(DynamicVector* vec);

int addToDynamicVector(DynamicVector *vec, Offer* offer);
int deleteFromDynamicVector(DynamicVector* vec, int position);
int updateFromDynamicVector(DynamicVector* vec, int old_position, Offer* new_offer);

Offer* getDynamicVector_elements(DynamicVector* vec);
int getDynamicVector_size(DynamicVector* vec);
