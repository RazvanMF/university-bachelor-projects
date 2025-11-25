#pragma once
#include "Service.h"

typedef struct {
	Service serv;
}UI;

UI createUI(Service* service);
void destroyUI(UI* ui);
void displayMenu();
void START_PROGRAM(UI* ui);

void getUserInput_Add(Service* service);
void getUserInput_Delete(Service* service);
void getUserInput_Update(Service* service);
void getUserInput_Display(Service* service);
void getUserInput_Filter(Service* service);
void getUserInput_Undo(Service* service);
void getUserInput_Redo(Service* service);
