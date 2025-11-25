package utils;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Stack;

public class ExeStack<T> implements IStack<T> {
    private Stack<T> stack;
    public ExeStack() {
        stack = new Stack<>();
    }

    @Override
    public T pop() {
        return stack.pop();
    }

    @Override
    public void push(T value) {
        stack.push(value);
    }

    @Override
    public boolean isEmpty() {
        return stack.isEmpty();
    }

    @Override
    public List<T> getReversed() {
        List<T> items;
        items = Arrays.asList((T[])stack.toArray());
        Collections.reverse(items);
        return items;
    }

    @Override
    public String toString() {
        return "ExeStack{stack = " + stack.toString() + "}";
    }
}
