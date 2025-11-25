package model.types;

public class CustomBooleanValue implements IValue {
    boolean value;
    public CustomBooleanValue(boolean val) {
        value = val;
    }

    public boolean getValue() {
        return value;
    }

    @Override
    public String toString() {
        return String.valueOf(value);
    }
    @Override
    public IType getType() {
        return new CustomBooleanType();
    }
}
