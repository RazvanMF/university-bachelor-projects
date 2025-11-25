package com.example.toyinterpreterguiversion_testversion.model.values;

import com.example.toyinterpreterguiversion_testversion.model.types.IType;

public interface IValue {
    IType getType();
    boolean equals(Object rhs);
    String toString();
}
