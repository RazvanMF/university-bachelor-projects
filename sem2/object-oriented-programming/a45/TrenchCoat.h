#pragma once
#include <string>
#include <iostream>

class TrenchCoat
{
private:
	int size;
	std::string color;
	int quantity;
	int price;
	std::string photograph;

public:
	TrenchCoat();
	TrenchCoat(int _size, std::string& _color, int _price, int _quantity, std::string& _photograph);

	int getSize() const;
	std::string getColor() const;
	int getQuantity() const;
	int getPrice() const;
	std::string getPhotograph() const;

	void setSize(const int _size);
	void setColor(const std::string& _color);
	void setQuantity(const int _quantity);
	void setPrice(const int _price);
	void setPhotograph(const std::string& _photograph);

	bool operator==(const TrenchCoat& other);
	friend std::ostream& operator<<(std::ostream& output, const TrenchCoat& tr);

	~TrenchCoat();

};

