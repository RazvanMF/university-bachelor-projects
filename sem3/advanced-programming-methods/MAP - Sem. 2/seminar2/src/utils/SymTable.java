package utils;

import java.util.HashMap;
import java.util.Map;

public class SymTable<Key, Value> implements IDictionary<Key, Value>{
    private Map<Key, Value> map;
    public SymTable() {
        map = new HashMap<>();
    }

    @Override
    public Value lookup(Key k) {
        return map.get(k);
    }

    @Override
    public boolean isDefined(Key k) {
        return map.containsKey(k);
    }

    @Override
    public void put(Key k, Value v) {
        map.put(k, v);
    }

    @Override
    public void update(Key k, Value v) {
        map.put(k, v);
    }

    @Override
    public String toString() {
        return "SymTable{dictionary =" + map.toString() + "}";
    }
}
