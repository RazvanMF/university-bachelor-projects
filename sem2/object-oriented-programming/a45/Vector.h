#pragma once
#include <string>
#include <iostream>

#define INIT_SIZE 100000
template <typename T> class Vector {
private:
	T* space;
	int size, capacity;

	void resize();
public:
	Vector(int _capacity = INIT_SIZE);
	int length();
	T* elements();

	Vector<T>& operator+= (T element);
	Vector<T>& operator-= (T element);
	Vector<T>& operator= (const Vector& v);

	bool update(const T& old_element, const T& new_element);
	int find(const T& element);
	void empty();

	void testonly_bringtozero();
	~Vector();
};

#pragma region IMPLEMENTATION

//Will resize the vector if it is full, by creating a new space twice the capacity and 
//moving all elements inside it, and deleting the old one 
//(INPUT: nothing, OUTPUT: nothing)
template<typename T>
inline void Vector<T>::resize()
{
	T* new_space = new T[this->capacity * 2];
	this->capacity *= 2;

	for (int i = 0; i < this->size; i++)
		new_space[i] = this->space[i];

	delete[] this->space;
	this->space = new_space;
	
}

//Constructor
template<typename T>
inline Vector<T>::Vector(int _capacity)
{
	this->space = new T[_capacity];
	this->size = 0;
	this->capacity = _capacity;

}

//Returns the length of the vector
//(INPUT: nothing, OUTPUT: int vector.size (current length))
template<typename T>
inline int Vector<T>::length()
{
	return this->size;
}

//Returns the length of the vector 
//(INPUT: nothing, OUTPUT: T* vector.space (dynamic array of type T))
template<typename T>
inline T* Vector<T>::elements()
{
	return this->space;
}

//Overloaded +=, meant to add an element of type T into the vector 
//(INPUT: T element(right hand value), OUTPUT: Vector<T> after_operation(left hand value))
template<typename T>
inline Vector<T>& Vector<T>::operator+=(T element)
{
	if (this->size == this->capacity)
		resize();

	this->space[this->size++] = element;
	return *this;
}

//Overloaded -=, meant to delete an element of type T into the vector 
//(INPUT: T element(right hand value), OUTPUT: Vector<T> after_operation(left hand value))
template<typename T>
inline Vector<T>& Vector<T>::operator-=(T element)
{
	for (int i = 0; i < size; i++) {
		if (element == this->space[i]) {
			for (int j = i; j < size; j++)
				this->space[j] = this->space[j + 1];
			size--;
		}
	}
	return *this;

}

//Overloaded =, meant to copy a vector into another (deep copy)
//(INPUT: Vector<T> source(right hand value), OUTPUT: Vector<T> destination(left hand value))
template<typename T>
inline Vector<T>& Vector<T>::operator=(const Vector<T>&v)
{
	if (this == &v)
		return *this;

	this->size = v.size;
	this->capacity = v.capacity;

	delete[] this->space;
	this->space = new T[this->capacity];

	for (int i = 0; i < this->size; i++)
		this->space[i] = v.space[i];

	return *this;

}

//This will search for an element inside the array and update it with a new one
//(INPUT: T old (to search and replace), T new (new value), OUTPUT: true/false, based on the success of the operation)
template<typename T>
inline bool Vector<T>::update(const T& old_element, const T& new_element)
{
	for (int i = 0; i < size; i++) {
		if (this->space[i] == old_element) {
			this->space[i] = new_element;
			return true;
		}
	}
	return false;
}

//This will search for an element inside the array return its position
//(INPUT: T element(to search), OUTPUT: element position (-1 if it does not exist))
template<typename T>
inline int Vector<T>::find(const T& element)
{
	for (int i = 0; i < size; i++) {
		if (this->space[i] == element) {
			return i;
		}
	}
	return -1;
}

//This will empty a vector
//(INPUT: nothing, OUTPUT: nothing)
template<typename T>
inline void Vector<T>::empty()
{
	T* new_space = new T[this->capacity];
	delete[] this->space;
	this->space = new_space;
	size = 0;
}

//Meant to be used only in tests, brings the capacity of a vector to 1, and deletes everything inside
//(INPUT: nothing, OUTPUT: nothing)
template<typename T>
inline void Vector<T>::testonly_bringtozero()
{
	T* new_space = new T[1];
	this->capacity = 1;
	delete[] this->space;
	this->space = new_space;
	size = 0;
}

//Destructor
template<typename T>
inline Vector<T>::~Vector()
{
	delete[] this->space;
}
#pragma endregion
