#pragma once
#include <vector>
using namespace std;

//DO NOT CHANGE THIS PART
typedef int TElem;
#define NULL_TELEM -11111

class Queue
{
private:
	TElem* space;
	int base, end, size, capacity;

	void resize();

public:
	Queue();

	//pushes an element to the end of the queue
	void push(TElem e);

	//returns the element from the front of the queue
	//throws exception if the queue is empty
	TElem top() const;

	//removes and returns the element from the front of the queue
	//throws exception if the queue is empty
	TElem pop();

	//checks if the queue is empty
	bool isEmpty() const;

	//returns the middle of the queue
	TElem getMiddle() const;

	//prints the contents of the queue (TEMPORARY)
	void print();

	// destructor
	~Queue();
};
