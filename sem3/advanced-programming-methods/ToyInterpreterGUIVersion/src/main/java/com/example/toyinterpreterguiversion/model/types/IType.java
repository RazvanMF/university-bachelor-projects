package com.example.toyinterpreterguiversion.model.types;

import com.example.toyinterpreterguiversion.model.values.IValue;

public interface IType {
    boolean equals(Object rhs);
    String toString();
    IValue defaultValue();

}
