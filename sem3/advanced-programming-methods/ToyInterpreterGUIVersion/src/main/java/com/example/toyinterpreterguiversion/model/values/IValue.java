package com.example.toyinterpreterguiversion.model.values;

import com.example.toyinterpreterguiversion.model.types.IType;

public interface IValue {
    IType getType();
    boolean equals(Object rhs);
    String toString();
}
