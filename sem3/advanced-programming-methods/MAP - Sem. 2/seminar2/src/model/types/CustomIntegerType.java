package model.types;

public class CustomIntegerType implements IType {
    @Override
    public boolean equals(Object rhs) {
        if (rhs instanceof CustomIntegerType)
            return true;
        return false;
    }

    @Override
    public String toString() {
        return "int";
    }
}
