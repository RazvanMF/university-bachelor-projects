
#include <exception>
#include "ListIterator.h"
#include "IteratedList.h"

IteratedList::IteratedList() {
	this->head = nullptr;
	this->length = 0;
}

int IteratedList::size() const {
	return this->length;
}

bool IteratedList::isEmpty() const {
	return this->length == 0;
}

ListIterator IteratedList::first() const {
	return ListIterator(*this);
}

TElem IteratedList::getElement(ListIterator pos) const {
	return pos.getCurrent();
}

TElem IteratedList::remove(ListIterator& pos) {
	if (!pos.valid())
		throw std::exception("lmao");


	if (pos.currentElement == head) {
		TElem old = head->info;
		head = head->next;
		length--;

		pos.next();

		return old;
	}

	if (!pos.hasnext()) {
		TElem old = pos.currentElement->info;
		pos.previousElement->next = nullptr;
		length--;

		pos.currentElement = nullptr;

		return old;
	}

	TElem old = pos.currentElement->info;
	pos.previousElement->next = pos.currentElement->next;
	pos.currentElement = pos.previousElement->next;
	length--;
	return old;
}

ListIterator IteratedList::search(TElem e) const{
	Node* local_arrow = this->head;
	Node* previous_arrow = nullptr;

	while (local_arrow) {
		if (local_arrow->info == e)
			break;
		previous_arrow = local_arrow;
		local_arrow = local_arrow->next;
	}

	ListIterator iterator{ *this };
	iterator.currentElement = local_arrow;
	iterator.previousElement = previous_arrow;
	return iterator;

}

TElem IteratedList::setElement(ListIterator pos, TElem e) {
	Node* pn;
	pn = pos.currentElement;
	if (pn == nullptr) {
		throw std::exception("lmao");
	}
	else {
		TElem old;
		old = pn->info;
		pn->info = e;
		return old;
	}
}

void IteratedList::addToPosition(ListIterator& pos, TElem e) {
	if (!pos.valid())
		throw std::exception("lmao");

	Node* new_node = new Node;
	new_node->info = e;
	new_node->next = pos.currentElement->next;
	pos.currentElement->next = new_node;

	pos.currentElement = pos.currentElement->next;
	length++;
}

void IteratedList::addToEnd(TElem e) {
	Node* new_node = new Node;

	new_node->info = e;
	new_node->next = nullptr;
	Node* iter = head;

	if (head == nullptr) {
		head = new_node;
		length++;
		return;
	}

	while (iter->next) {
		iter = iter->next;
	}
	iter->next = new_node;
	length++;
}

void IteratedList::addToBeginning(TElem e)
{
	Node* new_node = new Node;

	new_node->info = e;
	new_node->next = head;
	head = new_node;
	length++;
}

IteratedList::~IteratedList() {
	while (head != nullptr) {
		Node* p = head;
		head = head->next;
		delete p;
	}
}
