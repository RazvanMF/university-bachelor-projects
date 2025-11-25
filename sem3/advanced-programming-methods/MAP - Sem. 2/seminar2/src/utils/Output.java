package utils;

import java.util.ArrayList;
import java.util.List;

public class Output<T> implements IList<T>{
    private List<T> list;
    public Output(){
        list = new ArrayList<>();
    }

    @Override
    public void add(T value) {
        list.add(value);
    }

    @Override
    public void clear() {
        list.clear();
    }

    @Override
    public String toString() {
        return "Output{list =" + list.toString() + "}";
    }
}
