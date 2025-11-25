#include <iostream>
#include <string>
#include "TrenchCoat.h"
#include "Vector.h"
#include "Repository.h"
#include "Controller.h"
#include "UI.h"

#include "TESTS.h"

int main(int argc, char** argv)
{
	testall_Vector_TrenchCoat();
	testall_Repository();
	testall_Controller();

	{
	UI interface_application{};
	interface_application.Entrypoint();
	}
}
