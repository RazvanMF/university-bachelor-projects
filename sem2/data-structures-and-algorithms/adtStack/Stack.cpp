#include "Stack.h"
#include <exception>


using namespace std;


void Stack::resize()
{
	//THIS WILL RESIZE THE DYNAMIC ARRAY
	//COMPLEXITY: th(N), where N is the top_index

	//INPUT: nothing
	//OUTPUT: nothing

	TElem* new_space = new TElem[capacity * 2];

	for (int i = 0; i <= size; i++) {
		new_space[i] = space[i];
	}

	delete[] space;
	space = new_space;
	capacity *= 2;

}

Stack::Stack() {
	capacity = 1;
	space = new TElem[capacity];
	size = -1;

	//CONSTRUCTOR
}


void Stack::push(TElem e) {
	//WILL TAKE Telem e AND PUSHES IT INTO THE THE ARRAY
	//IF THE STACK IS FULL, IT WILL BE RESIZED

	//COMPLEXITY: BEST CASE = WORST CASE = AVERAGE CASE = th(1) amortized (2 trivial operations (assignment and incrementation))
	//INPUT: TElem e: element to add into the stack
	//OUTPUT: nothing

	if (size == capacity - 1)
		resize();
	
	space[++size] = e;
}

TElem Stack::top() const {
	//WILL RETURN THE TOP OF THE ARRAY, IN THIS CASE, THE TOP OF THE STACK, WITH INDEX AT top_index, OR THROW AN EXCEPTION

	//COMPLEXITY: BEST CASE = WORST CASE = AVERAGE CASE = O(1) (2 trivial operations (comparison and addition (for pointer arithmetics)))

	//INPUT: nothing
	//OUTPUT: TElem x: top of the stack
	//THROWS: exception("Stack is empty") if the stack is empty (symbolized by the top index being -1)

	if (size == -1)
		throw exception("Stack is empty");

	return space[size];
}

TElem Stack::pop() {
	//WILL DECREMENT top_index, THUS POPPING THE TOP ELEMENT FROM THE STACK. THAT ELEMENT WILL BE RETURNED BY THE FUNCTION, OR AN EXCEPTION WILL BE THROWN
	//IF THE STACK IS EMPTY

	//COMPLEXITY: BEST CASE = WORST CASE = AVERAGE CASE = th(1)

	//INPUT: nothing
	//OUTPUT: TElem x: top of the stack
	//THROWS: exception("Stack is empty") if the stack is empty (symbolized by the top index being -1)

	if (size == -1)
		throw exception("Stack is empty");

	return space[size--];
}


bool Stack::isEmpty() const {
	//WILL TELL IF THE STACK IF EMPTY BY COMPARING THE top_index WITH -1

	//COMPLEXITY: BEST CASE = WORST CASE = AVERAGE CASE = th(1)

	//INPUT: nothing
	//OUTPUT: true IF EMPTY, false IF NOT

	return size == -1;
}

Stack::~Stack() {
	//DESTRUCTOR
	delete[] space;
}