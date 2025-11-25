package com.example.toyinterpreterguiversion.model.types;

import com.example.toyinterpreterguiversion.model.values.IValue;
import com.example.toyinterpreterguiversion.model.values.StringValue;

public class StringType implements IType {

    @Override
    public boolean equals(Object rhs) {
        return rhs instanceof StringType;
    }

    @Override
    public String toString() {
        return "string";
    }

    @Override
    public IValue defaultValue() {
        return new StringValue("");
    }
}
