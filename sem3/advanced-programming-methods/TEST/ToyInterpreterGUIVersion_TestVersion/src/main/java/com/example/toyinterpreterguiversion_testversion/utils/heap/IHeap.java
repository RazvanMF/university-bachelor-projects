package com.example.toyinterpreterguiversion_testversion.utils.heap;

import com.example.toyinterpreterguiversion_testversion.exceptions.StandardException;

public interface IHeap<T> {
    T lookup(int addr);
    boolean isDefined(int addr);
    int put(T value);
    void update(int addr, T value);
    void remove(int addr) throws StandardException;
}
