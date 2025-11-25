#pragma once
#include "Vector.h"
#include "TrenchCoat.h"

class Repository {
private:
	Vector<TrenchCoat> products;

public:
	Repository();
	~Repository();

	bool addToRepository(const TrenchCoat& trenchcoat_to_add);
	bool deleteFromRepository(const TrenchCoat& trenchcoat_to_delete);
	bool updateIntoRepository(const TrenchCoat& old_trenchcoat, const TrenchCoat& new_trenchcoat);

	int lengthRepository();
	TrenchCoat* elementsRepository();
	int isInsideRepository(const TrenchCoat& trenchcoat_to_find);

	//void printRepository();

	void Initialize();
};