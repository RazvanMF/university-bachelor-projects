package com.example.toyinterpreterguiversion_testversion.model.types;

import com.example.toyinterpreterguiversion_testversion.model.values.IValue;

public interface IType {
    boolean equals(Object rhs);
    String toString();
    IValue defaultValue();

}
