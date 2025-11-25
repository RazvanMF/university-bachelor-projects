#include "ListIterator.h"
#include "IteratedList.h"
#include <exception>

ListIterator::ListIterator(const IteratedList& list) : list(list) {
	this->currentElement = list.head;
	this->previousElement = nullptr;
}

void ListIterator::first() {
	this->currentElement = list.head;
	this->previousElement = nullptr;
}

void ListIterator::next() {
	if (currentElement == nullptr)
		throw std::exception("lmao");

	previousElement = currentElement;
	currentElement = currentElement->next;

}

bool ListIterator::valid() const {
	return currentElement != nullptr;
}

TElem ListIterator::getCurrent() const {
	if (currentElement == nullptr) 
		throw std::exception("lmao");
	
	return currentElement->info;
}

bool ListIterator::hasnext() const
{
	return currentElement->next != nullptr;
}



