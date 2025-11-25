#define _DEBUG 
#define _CRTDBG_MAP_ALLOC
#include <stdio.h>
#include <crtdbg.h>
#include "Offer.h"
#include "OfferRepo.h"
#include "Service.h"
#include "UI.h"

#include "Tests.h"


int main()
{
	testVectorFunctionalities();
	testRepoFunctionalities();
	testServiceFunctionalities();


	int MAX_SIZE = 100000;
	Repository* repo = createRepository(MAX_SIZE);
	Service service = createService(repo);
	UI ui = createUI(&service);

	START_PROGRAM(&ui);

	//AFTER PROGRAM COMPLETION, CLEAR MEMORY SO NO MEMORY LEAKS CAN ARISE.
	destroyRepository(ui.serv.repository);
	for (int i = 0; i < ui.serv.undo_index; i++) {
		destroyOffer(&ui.serv.undos[i].old_offer);
		destroyOffer(&ui.serv.undos[i].new_offer);
	}
	free(ui.serv.undos);

	for (int i = 0; i < ui.serv.redo_index; i++) {
		destroyOffer(&ui.serv.redos[i].old_offer);
		destroyOffer(&ui.serv.redos[i].new_offer);
	}
	free(ui.serv.redos);

	_CrtDumpMemoryLeaks();
	return 0;
}
