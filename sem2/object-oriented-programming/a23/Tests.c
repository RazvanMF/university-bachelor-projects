#include "Tests.h"
#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int testVectorFunctionalities()
{
	printf("TESTS:\n");
	testVectorAdd();
	testVectorRemove();
	testVectorUpdate();
	printf("\n");
	return 0;
}

int testRepoFunctionalities()
{
	testRepoFind();
	testRepoAdd();
	testRepoRemove();
	testRepoUpdate();
	printf("\n");
	return 0;
}

int testServiceFunctionalities()
{
	testServiceFilter();
	testServiceUndo();
	testServiceRedo();
	printf("\n");
	return 0;
}

int testVectorAdd()
{
	DynamicVector *test_vector = createDynamicVector(10);
	int old_size = test_vector->size;

	Offer of = createOffer("test", "test", "test", 0);
	addToDynamicVector(test_vector, &of);
	int new_size = test_vector->size;

	assert(old_size == new_size - 1);
	assert(strcmp(test_vector->space[0].type, "test") == 0);
	assert(strcmp(test_vector->space[0].destination, "test") == 0);
	assert(strcmp(test_vector->space[0].departure_date, "test") == 0);
	assert(test_vector->space[0].price == 0);

	printf("Vector Add - passed\n");
	//destroyOffer(&of);
	destroyDynamicVector(test_vector);
	return 0;
}

int testVectorRemove()
{
	DynamicVector* test_vector = createDynamicVector(10);

	Offer of = createOffer("test", "test", "test", 0);
	addToDynamicVector(test_vector, &of);
	int old_size = test_vector->size;

	deleteFromDynamicVector(test_vector, 0);
	int new_size = test_vector->size;

	assert(new_size == 0);

	printf("Vector Remove - passed\n");
	//destroyOffer(&of);
	destroyDynamicVector(test_vector);
	return 0;
}

int testVectorUpdate()
{
	DynamicVector* test_vector = createDynamicVector(10);
	int old_size = test_vector->size;

	Offer of1 = createOffer("test", "test", "test", 0);
	Offer of2 = createOffer("tset", "tset", "tset", 9999);
	addToDynamicVector(test_vector, &of1);
	updateFromDynamicVector(test_vector, 0, &of2);

	assert(strcmp(test_vector->space[0].type, "tset") == 0);
	assert(strcmp(test_vector->space[0].destination, "tset") == 0);
	assert(strcmp(test_vector->space[0].departure_date, "tset") == 0);
	assert(test_vector->space[0].price == 9999);

	printf("Vector Update - passed\n");
	//destroyOffer(&of);
	destroyDynamicVector(test_vector);
	return 0;
}

int testRepoFind()
{
	Repository* repo = createRepository(20);
	Offer of1 = createOffer("test", "test", "test", 0);
	addToRepository(repo, &of1);
	Offer* found = findInsideRepository(repo, of1.destination, of1.departure_date);

	assert(strcmp(found->type, of1.type) == 0);
	assert(strcmp(found->destination, of1.destination) == 0);
	assert(strcmp(found->departure_date, of1.departure_date) == 0);
	assert(found->price == of1.price);

	printf("Repo Find - passed\n");
	destroyRepository(repo);
	return 0;
}

int testRepoAdd() {
	Repository* repo = createRepository(20);
	Offer of1 = createOffer("test", "test", "test", 0);
	addToRepository(repo, &of1);

	int size = lengthRepository(repo);
	assert(size == 1);

	assert(strcmp(repo->offers->space[0].type, "test") == 0);
	assert(strcmp(repo->offers->space[0].destination, "test") == 0);
	assert(strcmp(repo->offers->space[0].departure_date, "test") == 0);
	assert(repo->offers->space[0].price == 0);

	printf("Repo Add - passed\n");
	destroyRepository(repo);
	return 0;
}

int testRepoRemove()
{
	Repository* repo = createRepository(20);
	Offer of1 = createOffer("test", "test", "test", 0);
	addToRepository(repo, &of1);
	deleteFromRepository(repo, &of1);

	int size = lengthRepository(repo);
	assert(size == 0);

	printf("Repo Remove - passed\n");
	destroyRepository(repo);
	return 0;
}

int testRepoUpdate()
{
	Repository* repo = createRepository(20);
	Offer of1 = createOffer("test", "test", "test", 0);
	Offer of2 = createOffer("tset", "tset", "tset", 9999);

	addToRepository(repo, &of1);
	updateIntoRepository(repo, &of1, &of2);

	assert(lengthRepository(repo) == 1);
	assert(strcmp(repo->offers->space[0].type, "tset") == 0);
	assert(strcmp(repo->offers->space[0].destination, "tset") == 0);
	assert(strcmp(repo->offers->space[0].departure_date, "tset") == 0);
	assert(repo->offers->space[0].price == 9999);

	printf("Repo Update - passed\n");
	destroyRepository(repo);
	return 0;
}

int testServiceFilter()
{
	//INITIALIZATION DATA:
	//Offer offer1 = createOffer("seaside", "Caen", "16/03/2020", 9327);
	//Offer offer2 = createOffer("mountain", "Havana", "01/01/2072", 1994);
	//Offer offer3 = createOffer("city break", "Varna", "11/11/1444", 3212);
	//Offer offer4 = createOffer("seaside", "Alicante", "03/01/1980", 2433);
	//Offer offer5 = createOffer("mountain", "Venetia de Jos", "21/05/1889", 1);
	//Offer offer6 = createOffer("city break", "Istanbul", "29/05/1453", 1920);
	//Offer offer7 = createOffer("seaside", "Nuuk", "08/05/1999", 4230);
	//Offer offer8 = createOffer("mountain", "Olympus Mons", "01/01/2320", 23134);
	//Offer offer9 = createOffer("city break", "New York", "01/06/2008", 1191);
	//Offer offer10 = createOffer("seaside", "Athos", "12/12/1780", 6249);

	//4 SEASIDES AFTER 01/01/1000
	//2 SEASIDES AFTER 01/01/1990

	Repository* repo = createRepository(20);
	Service serv = createService(repo);

	assert(lengthRepository(serv.repository) == 10);

	Offer* filtered;
	int size = 0, * sizeptr = &size;

	filtered = performFiltering(&serv, "seaside", "01/01/1000", sizeptr);
	assert(size == 4);
	free(filtered);

	filtered = performFiltering(&serv, "seaside", "01/01/1990", sizeptr);
	assert(size == 2);
	free(filtered);

	printf("Service Filter - passed\n");
	destroyRepository(serv.repository);
	for (int i = 0; i < serv.undo_index; i++) {
		destroyOffer(&serv.undos[i].old_offer);
		destroyOffer(&serv.undos[i].new_offer);
	}
	free(serv.undos);

	for (int i = 0; i < serv.redo_index; i++) {
		destroyOffer(&serv.redos[i].old_offer);
		destroyOffer(&serv.redos[i].new_offer);
	}
	free(serv.redos);
	return 0;
}

int testServiceUndo()
{
	Repository* repo = createRepository(20);
	Service serv = createService(repo);

	assert(lengthRepository(serv.repository) == 10);

	addToRepo_SERV(&serv, "seaside", "test_add", "01/01/1000", 10);
	assert(lengthRepository(serv.repository) == 11);
	performUndoOperation(&serv);
	assert(lengthRepository(serv.repository) == 10);

	deleteFromRepo_SERV(&serv, "Caen", "16/03/2020");
	assert(lengthRepository(serv.repository) == 9);
	performUndoOperation(&serv);
	assert(lengthRepository(serv.repository) == 10);

	updateIntoRepo_SERV(&serv, "Caen", "16/03/2020", "mountain", "naeC", "02/02/3061", 9999);
	assert(findInsideRepository(serv.repository, "naeC", "02/02/3061") != NULL);
	assert(findInsideRepository(serv.repository, "Caen", "16/03/2020") == NULL);
	performUndoOperation(&serv);
	assert(findInsideRepository(serv.repository, "naeC", "02/02/3061") == NULL);
	assert(findInsideRepository(serv.repository, "Caen", "16/03/2020") != NULL);

	printf("Service Undo - passed\n");
	destroyRepository(serv.repository);
	for (int i = 0; i < serv.undo_index; i++) {
		destroyOffer(&serv.undos[i].old_offer);
		destroyOffer(&serv.undos[i].new_offer);
	}
	free(serv.undos);

	for (int i = 0; i < serv.redo_index; i++) {
		destroyOffer(&serv.redos[i].old_offer);
		destroyOffer(&serv.redos[i].new_offer);
	}
	free(serv.redos);
}

int testServiceRedo()
{
	Repository* repo = createRepository(20);
	Service serv = createService(repo);

	assert(lengthRepository(serv.repository) == 10);

	addToRepo_SERV(&serv, "seaside", "test_add", "01/01/1000", 10);
	assert(lengthRepository(serv.repository) == 11);
	performUndoOperation(&serv);
	assert(lengthRepository(serv.repository) == 10);
	performRedoOperation(&serv);
	assert(lengthRepository(serv.repository) == 11);

	deleteFromRepo_SERV(&serv, "Caen", "16/03/2020");
	assert(lengthRepository(serv.repository) == 10);
	performUndoOperation(&serv);
	assert(lengthRepository(serv.repository) == 11);
	performRedoOperation(&serv);
	assert(lengthRepository(serv.repository) == 10);

	addToRepo_SERV(&serv, "seaside", "Caen", "16/03/2020", 1000);
	updateIntoRepo_SERV(&serv, "Caen", "16/03/2020", "mountain", "naeC", "02/02/3061", 9999);
	assert(findInsideRepository(serv.repository, "naeC", "02/02/3061") != NULL);
	assert(findInsideRepository(serv.repository, "Caen", "16/03/2020") == NULL);
	performUndoOperation(&serv);
	assert(findInsideRepository(serv.repository, "naeC", "02/02/3061") == NULL);
	assert(findInsideRepository(serv.repository, "Caen", "16/03/2020") != NULL);
	performRedoOperation(&serv);
	assert(findInsideRepository(serv.repository, "naeC", "02/02/3061") != NULL);
	assert(findInsideRepository(serv.repository, "Caen", "16/03/2020") == NULL);

	printf("Service Redo - passed\n");
	destroyRepository(serv.repository);
	for (int i = 0; i < serv.undo_index; i++) {
		destroyOffer(&serv.undos[i].old_offer);
		destroyOffer(&serv.undos[i].new_offer);
	}
	free(serv.undos);

	for (int i = 0; i < serv.redo_index; i++) {
		destroyOffer(&serv.redos[i].old_offer);
		destroyOffer(&serv.redos[i].new_offer);
	}
	free(serv.redos);
}
