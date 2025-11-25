#include "Queue.h"
#include <exception>
#include <iostream>

using namespace std;


Queue::Queue() {
	//CONSTRUCTOR
	capacity = 1;
	space = new TElem[capacity];
	base = 0; end = -1; size = 0;
}

void Queue::resize() {
	//WILL RESIZE AND REORDER THE ELEMENTS INSIDE THE QUEUE

	//COMPLEXITY: O(size), best cases are when the size is small

	//INPUT: nothing
	//OUTPUT: nothing

	TElem* new_space = new TElem[capacity * 2];
	int index = 0;

	if (base > end) {
		for (int i = base; i < capacity; i++)
			new_space[index++] = space[i];
		for (int i = 0; i <= end; i++)
			new_space[index++] = space[i];
	}
	else
		for (int i = base; i <= end; i++)
			new_space[index++] = space[i];

	delete[] space;
	space = new_space;
	capacity *= 2;
	
	base = 0; end = index - 1;
}


void Queue::push(TElem elem) {
	//WILL PUSH TElem elem into the queue by incrementing end and assigning to the array on the current position the element
	//The array is circular, so, when the maximum size is reached, if it can put the element on the first position, it will

	//COMPLEXITY: BEST CASE = WORST CASE = AVERAGE CASE = th(1) (only trivial operations)

	//INPUT: TElem elem: the element we have to add to the queue
	//OUTPUT: Nothing

	if (size == capacity)
		resize();

	if (end == capacity - 1)
		end = -1;

	space[++end] = elem;
	size++;
}


TElem Queue::top() const {
	//WILL return the first element of the queue, if the queue is empty
	//COMPLEXITY: BEST CASE = WORST CASE = AVERAGE CASE = th(1) (only trivial operations)

	//INPUT: nothing
	//OUTPUT: TElem x: first element of the queue
	//THROWS: exception("Queue is empty") if the queue is empty

	if (size == 0)
		throw exception("Queue is empty");

	return space[base];
}

TElem Queue::pop() {
	//WILL POP the first element of the queue, by incrementing base_circular.
	//The array is circular, so, if base_circular is MAX_SIZE, it will go back to 0

	//COMPLEXITY: BEST CASE = WORST CASE = AVERAGE CASE = th(1) (only trivial operations)

	//INPUT: nothing
	//OUTPUT: TElem x: first element of the queue
	//THROWS: exception("Queue is empty") if the queue is empty

	if (size == 0)
		throw exception("Queue is empty");

	if (base == capacity - 1)
		base = 0;

	size--;
	return space[base++];

}

bool Queue::isEmpty() const {
	//WILL TELL if the queue is empty, by comparing the size of the queue to 0

	//COMPLEXITY: BEST CASE = WORST CASE = AVERAGE CASE = th(1) (only trivial operations)

	//INPUT: nothing
	//OUTPUT: true, if the size is 0, false otherwise

	return size == 0;
}

TElem Queue::getMiddle() const
{
	int middle_position = base;
	int mvmt = size % 2 == 1 ? (size / 2) : size / 2 - 1;

	if (this->space[middle_position + mvmt] < NULL_TELEM) {  //means it's undefined
		while (this->space[middle_position] > NULL_TELEM) {
			middle_position++;
			mvmt--;
		}

		middle_position = 0;
		return space[middle_position + mvmt];
	}
	else
		return space[middle_position + mvmt];

}

void Queue::print()
{
	cout << "IN ARRAY:\n";
	for (int i = 0; i < this->size; i++)
		cout << this->space[i] << ' ';
	cout << "\nIN ORDER:\n";
	if (base > end) {
		for (int i = base; i < capacity; i++)
			cout << this->space[i] << ' ';
		for (int i = 0; i <= end; i++)
			cout << this->space[i] << ' ';
	}
	else
		for (int i = base; i <= end; i++)
			cout << this->space[i] << ' ';
	cout << '\n';
}


Queue::~Queue() {
	//DESTRUCTOR
	delete[] space;
}

