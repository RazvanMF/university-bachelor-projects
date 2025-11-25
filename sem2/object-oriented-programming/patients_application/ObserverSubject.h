#pragma once
#include <vector>
class Observer
{
public:
	virtual void update() = 0;
};

class Subject
{
public:
	std::vector<Observer*> observers;
	void registerObserver(Observer* to_add) {
		observers.push_back(to_add);
	}
	void unregisterObserver(Observer* to_remove) {
		observers.erase(find(observers.begin(), observers.end(), to_remove));
	}
	void notify() {
		for (Observer* o : observers) {
			o->update();
		}
	}
};

