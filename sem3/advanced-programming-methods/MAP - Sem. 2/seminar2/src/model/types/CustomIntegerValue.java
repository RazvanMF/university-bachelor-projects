package model.types;

public class CustomIntegerValue implements IValue {
    int value;
    public CustomIntegerValue(int val) {
        value = val;
    }

    public int getValue() {
        return value;
    }

    @Override
    public String toString() {
        return String.valueOf(value);
    }
    @Override
    public IType getType() {
        return new CustomIntegerType();
    }
}
