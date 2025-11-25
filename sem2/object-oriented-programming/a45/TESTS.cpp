#include <assert.h>

#include "TrenchCoat.h"
#include "Vector.h"
#include "Repository.h"
#include "Controller.h"

void testall_Vector_TrenchCoat() {
	Vector<TrenchCoat> test_space;

	std::string color, photo;
	color = "lightgrey", photo = "trenchcoats.com/lightgrey12";
	TrenchCoat tr1{ 12, color, 199, 21, photo };

	assert(tr1.getColor() == "lightgrey");
	assert(tr1.getPhotograph() == "trenchcoats.com/lightgrey12");
	assert(tr1.getSize() == 12);
	assert(tr1.getPrice() == 199);
	assert(tr1.getQuantity() == 21);

	tr1.setSize(20); tr1.setColor("red"); tr1.setPrice(399); tr1.setQuantity(59); tr1.setPhotograph("trenchcoats.com/red20");

	assert(tr1.getColor() == "red");
	assert(tr1.getPhotograph() == "trenchcoats.com/red20");
	assert(tr1.getSize() == 20);
	assert(tr1.getPrice() == 399);
	assert(tr1.getQuantity() == 59);

	color = "darkgrey", photo = "trenchcoats.com/darkgrey30";
	TrenchCoat tr2{ 30, color, 349, 19, photo };

	color = "black", photo = "trenchcoats.com/black29";
	TrenchCoat tr3{ 29, color, 129, 42, photo };

	color = "red", photo = "trenchcoats.com/red1";
	TrenchCoat trno{ 1, color, 129, 42, photo };

	std::cout << tr1;
	system("CLS");


	test_space += tr1;
	assert(test_space.length() == 1);
	assert(test_space.find(tr1) == 0);

	test_space -= tr1;
	assert(test_space.length() == 0);

	test_space += tr3;
	test_space.update(tr3, tr2);
	assert(test_space.length() == 1);
	assert(test_space.find(tr2) == 0);

	TrenchCoat* elems = test_space.elements();
	assert(elems[0].getSize() == tr2.getSize());
	
	Vector<TrenchCoat> tester_space;
	tester_space = test_space;

	tester_space.empty();
	test_space = test_space;
	test_space.update(trno, tr1);

	test_space.testonly_bringtozero();
	test_space += tr1; test_space += tr2;
	assert(test_space.length() == 2);
}

void testall_Repository() {
	Repository test_repo;

	std::string color, photo;
	color = "lightgrey", photo = "trenchcoats.com/lightgrey12";
	TrenchCoat tr1{ 12, color, 199, 21, photo };

	color = "darkgrey", photo = "trenchcoats.com/darkgrey30";
	TrenchCoat tr2{ 30, color, 349, 19, photo };

	color = "black", photo = "trenchcoats.com/black29";
	TrenchCoat tr3{ 29, color, 129, 42, photo };

	color = "opaque", photo = "trenchcoats.com/opaque1";
	TrenchCoat trnew{ 1, color, 1, 1, photo };

	assert(test_repo.lengthRepository() == 10);

	test_repo.deleteFromRepository(tr1);
	assert(test_repo.lengthRepository() == 9);
	assert(test_repo.isInsideRepository(tr1) == -1);
	assert(test_repo.deleteFromRepository(tr1) == false);

	test_repo.addToRepository(tr1);
	assert(test_repo.lengthRepository() == 10);
	assert(test_repo.isInsideRepository(tr1) == 9);
	assert(test_repo.addToRepository(tr1) == false);

	test_repo.updateIntoRepository(tr1, trnew);
	assert(test_repo.isInsideRepository(trnew) == 9);
	assert(test_repo.updateIntoRepository(tr1, tr1) == false);

	TrenchCoat* elems = test_repo.elementsRepository();
	assert(elems[9].getSize() == trnew.getSize());
	
}

void testall_Controller() {
	Controller test_controller;

	assert(test_controller.ADMIN_GetSizeOfStorage() == 10);

	std::string color, photo;
	color = "lightgrey", photo = "trenchcoats.com/lightgrey12";
	TrenchCoat tr1{ 12, color, 199, 21, photo };
	color = "opaque", photo = "trenchcoats.com/opaque1";
	TrenchCoat trnew{ 1, color, 1, 1, photo };


	test_controller.ADMIN_AddTrenchCoat(1, color, 1, 1, photo);
	assert(test_controller.ADMIN_GetSizeOfStorage() == 11);
	assert(test_controller.ADMIN_FindTrenchCoat(1, color, photo) == 10);

	test_controller.ADMIN_DeleteTrenchCoat(1, color, photo);
	assert(test_controller.ADMIN_GetSizeOfStorage() == 10);
	assert(test_controller.ADMIN_FindTrenchCoat(1, color, photo) == -1);

	std::string old_color = "lightgrey", old_photo = "trenchcoats.com/lightgrey12";
	test_controller.ADMIN_UpdateTrenchCoat(12, old_color, old_photo, 1, color, 1, 1, photo);
	assert(test_controller.ADMIN_FindTrenchCoat(1, color, photo) == 0);

	TrenchCoat* all_elements = test_controller.ADMIN_GetAllTrenchcoats();
	assert(all_elements[0].getSize() == trnew.getSize());

	color = "ex", photo = "trenchcoats.com/ex-2";
	assert(test_controller.ADMIN_AddTrenchCoat(-2, color, 199, 21, photo) == false);
	color = "opaque", photo = "lamo";
	assert(test_controller.ADMIN_AddTrenchCoat(10, color, 199, 21, photo) == false);

}