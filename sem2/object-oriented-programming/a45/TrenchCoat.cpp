#include "TrenchCoat.h"

TrenchCoat::TrenchCoat() : size{ 0 }, color{ "" }, price{ 0 }, quantity{ 0 }, photograph{ "" } {}

TrenchCoat::TrenchCoat(int _size, std::string& _color, int _price, int _quantity, std::string& _photograph) : 
	size{ _size }, color{ _color }, price{ _price }, quantity{ _quantity }, photograph{ _photograph } {}

int TrenchCoat::getSize() const
{
	return this->size;
}

std::string TrenchCoat::getColor() const
{
	return this->color;
}

int TrenchCoat::getQuantity() const
{
	return this->quantity;
}

int TrenchCoat::getPrice() const
{
	return this->price;
}

std::string TrenchCoat::getPhotograph() const
{
	return this->photograph;
}

void TrenchCoat::setSize(const int _size)
{
	this->size = _size;
}

void TrenchCoat::setColor(const std::string& _color)
{
	this->color = _color;
}

void TrenchCoat::setQuantity(const int _quantity)
{
	this->quantity = _quantity;
}

void TrenchCoat::setPrice(const int _price)
{
	this->price = _price;
}

void TrenchCoat::setPhotograph(const std::string& _photograph)
{
	this->photograph = _photograph;
}

bool TrenchCoat::operator==(const TrenchCoat& other)
{
	if (this->photograph == other.photograph && this->size == other.size && this->color == other.color)
		return true;
	return false;
}

std::ostream& operator<<(std::ostream& output, const TrenchCoat& tr)
{
	std::string info;
	info = "This trenchcoat is size "; info += std::to_string(tr.getSize());
	info += ", colored "; info += tr.getColor();
	info += ", and costs "; info += std::to_string(tr.getPrice());
	info += ". We have "; info += std::to_string(tr.getQuantity());
	info += " in stock, and it can be seen at https://www."; info += tr.getPhotograph();
	info += "\n";

	output << info;
	return output;
}

TrenchCoat::~TrenchCoat()
{
}
