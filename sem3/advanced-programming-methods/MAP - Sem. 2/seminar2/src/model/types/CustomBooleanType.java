package model.types;

public class CustomBooleanType implements IType {
    @Override
    public boolean equals(Object rhs) {
        if (rhs instanceof CustomBooleanType)
            return true;
        return false;
    }

    @Override
    public String toString() {
        return "bool";
    }
}
