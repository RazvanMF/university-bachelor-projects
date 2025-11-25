#define _CRTDBG_MAP_ALLOC
#include "Vector.h"
#include <stdlib.h>

DynamicVector* createDynamicVector(int max_capacity)
{
	DynamicVector* vect = malloc(sizeof(DynamicVector));
	vect->size = 0;
	vect->max_capacity = max_capacity;
	vect->space = (Offer*)malloc(sizeof(Offer) * max_capacity);
	return vect;
}

void destroyDynamicVector(DynamicVector* vec)
{
	for (int i = 0; i < vec->size; i++) {
		destroyOffer(&(vec->space[i]));
	}
	free(vec->space);
	free(vec);
}

int addToDynamicVector(DynamicVector* vec, Offer* offer)
{
	vec->space[vec->size++] = *offer;
	return 0;
}

int deleteFromDynamicVector(DynamicVector* vec, int position)
{
	destroyOffer(&(vec->space[position]));
	memmove(vec->space + position, vec->space + (position + 1), sizeof(Offer) * (vec->size - position + 1));
	vec->size--;
	return 0;
}

int updateFromDynamicVector(DynamicVector* vec, int old_position, Offer* new_offer)
{
	destroyOffer(&(vec->space[old_position]));
	vec->space[old_position] = *new_offer;
	return 0;
}

Offer* getDynamicVector_elements(DynamicVector* vec)
{
	return vec->space;
}

int getDynamicVector_size(DynamicVector* vec)
{
	return vec->size;
}
