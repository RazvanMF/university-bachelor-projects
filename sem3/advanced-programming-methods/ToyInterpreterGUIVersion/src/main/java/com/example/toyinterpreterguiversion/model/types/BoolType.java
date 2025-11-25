package com.example.toyinterpreterguiversion.model.types;

import com.example.toyinterpreterguiversion.model.values.BoolValue;
import com.example.toyinterpreterguiversion.model.values.IValue;

public class BoolType implements IType {
    @Override
    public boolean equals(Object rhs) {
        if (rhs instanceof BoolType)
            return true;
        return false;
    }

    @Override
    public String toString() {
        return "bool";
    }

    @Override
    public IValue defaultValue() {
        return new BoolValue(false);
    }
}
