// 5. a. Determine the greatest common divisors of elements from a list.
//    b.Insert an element on the n - position in a list.

#include <iostream>
#include <algorithm>
#include <numeric>

#include <stdlib.h>
#include <time.h>


typedef struct Node {
	int info;
	Node* next;
};

typedef struct List {
	Node* head;
	int size;
};

void AddToBeginning(int info, List* list) {
	Node* new_node = new Node;
	new_node->info = info;
	new_node->next = list->head;
	list->head = new_node;
	list->size += 1;
}

void AddToEnd(int info, List* list) {
	if (list->head == nullptr) {
		Node* new_node = new Node;
		new_node->info = info;
		new_node->next = nullptr;
		list->head = new_node;
		list->size += 1;
		return;
	}

	Node* arrow = list->head;
	while (arrow->next) {
		arrow = arrow->next;
	}

	Node* new_node = new Node;
	new_node->info = info;
	new_node->next = nullptr;
	arrow->next = new_node;
	list->size += 1;
}

void DummyListGenerator(int option, List* list) {
	for (int i = 1; i < 11; i++) {
		switch (option) {
		case 1:
			AddToEnd(i, list);
			break;
		case 2:
			if ((i & 1) == 1)
				AddToEnd(i * 4, list);
			else
				AddToEnd(i * 4 - 2, list);

			break;
		case 3:
			AddToEnd(rand() % 250, list);
			break;
		}
	}
}

void Print(List* list) {
	Node* arrow = list->head;
	while (arrow) {
		std::cout << arrow->info << " ";
		arrow = arrow->next;
	}
	std::cout << "\n";
}

int GCDrec(List* list, Node* arrow) {
	/*
		GCDrec(l1, l2, ..., ln, index) = ___ gcd(l1, GCDrec(l2, l3, ..., ln, index + 1)), index != n
										 \__ ln, index == n
	*/

	if (arrow->next == nullptr)
		return arrow->info;
	return std::gcd(arrow->info, GCDrec(list, arrow->next));
}

Node* Insertion(List* initialList, Node* arrow, int position, int index, int elem) {
	/*
		Insertion(l1, l2, ..., ln, pos, ind, elem) = ___ {l1} Reunion Insertion(l2, l3, ..., ln, pos, ind + 1, elem), ind != pos
													 \__ {elem} Reunion {l1} Reunion Insertion(l2, l3, ..., ln, pos, ind + 1, elem), ind = pos
	*/


	if (arrow == nullptr)
		return nullptr;

	if (position == index) {
		Node* modified_node = new Node();
		Node* postmod_node = new Node();

		modified_node->info = elem;
		modified_node->next = postmod_node;

		postmod_node->info = arrow->info;
		postmod_node->next = Insertion(initialList, arrow->next, position, index + 1, elem);
		return modified_node;
	}
	else {
		Node* new_node = new Node();
		new_node->info = arrow->info;
		new_node->next = Insertion(initialList, arrow->next, position, index + 1, elem);
		return new_node;
	}
}

List* InsertionDriver(List* initialList, Node* arrow, int position, int index, int elem) {
	List* newList = new List();
	newList->head = Insertion(initialList, arrow, position, index, elem);
	newList->size = initialList->size + 1;
	return newList;
}



int main() {
	srand(time(NULL));

	List* dummyList = new List;
	dummyList->head = nullptr;
	dummyList->size = 0;

	DummyListGenerator(2, dummyList);
	Print(dummyList);

	Node* arrow = dummyList->head;
	std::cout << GCDrec(dummyList, arrow);

	std::cout << "\n\n\n";
	arrow = dummyList->head;
	List* godhelpusall = InsertionDriver(dummyList, arrow, 5, 0, 100);
	Print(godhelpusall);
}
