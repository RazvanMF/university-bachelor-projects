#include "ShortTest.h"
#include "Queue.h"
#include <assert.h>
#include <iostream>

void testAll() { 
	Queue q;
	assert(q.isEmpty() == true);
	q.push(5);
	q.push(1);
	q.push(10);
	assert(q.isEmpty() == false);
	assert(q.top() == 5);
	assert(q.pop() == 5);
	assert(q.top() == 1);
	assert(q.pop() == 1);
	assert(q.top() == 10);
	assert(q.pop() == 10);
	assert(q.isEmpty() == true);

	testMiddleOddNormal();
	testMiddleEvenNormal();
	testMiddleOddCircular();
	testMiddleEvenCircular();

	std::cout << "Test middle\n";
}

void testMiddleOddNormal() {
	Queue q;
	for (int i = 1; i <= 7; i++)
		q.push(i);

	//1 2 3 4 5 6 7
	assert(q.getMiddle() == 4);
}

void testMiddleEvenNormal() {
	Queue q;
	for (int i = 1; i <= 16; i++)
		q.push(i);

	//1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16
	assert(q.getMiddle() == 8 || q.getMiddle() == 9);
}

void testMiddleOddCircular() {
	Queue q;
	for (int i = 1; i <= 8; i++) //only up to 8, since going to 9 will increase the capacity to 16
		q.push(i);

	for (int i = 1; i <= 5; i++)
		q.pop();

	for (int i = 1; i <= 4; i++)
		q.push(i);

	//1 2 3 4 NULL 6 7 8 (quque begins from 6)
	assert(q.getMiddle() == 1);
}

void testMiddleEvenCircular() {
	Queue q;
	for (int i = 1; i <= 16; i++) //only up to 16, since going to 17 will increase the capacity to 32
		q.push(i);

	for (int i = 1; i <= 8; i++)
		q.pop();

	for (int i = 1; i <= 4; i++)
		q.push(i);

	//1 2 3 4 NULL NULL NULL NULL 9 10 11 12 13 14 15 16 (ququ begins from 9)
	assert(q.getMiddle() == 13 ||q.getMiddle() == 14);
}

