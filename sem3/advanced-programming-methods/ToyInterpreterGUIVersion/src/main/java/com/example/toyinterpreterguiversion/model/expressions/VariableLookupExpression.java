package com.example.toyinterpreterguiversion.model.expressions;

import com.example.toyinterpreterguiversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion.model.types.IType;
import com.example.toyinterpreterguiversion.model.values.IValue;
import com.example.toyinterpreterguiversion.utils.DictionaryADT;
import com.example.toyinterpreterguiversion.utils.HeapADT;

public class VariableLookupExpression implements IExpression{
    String name;
    public VariableLookupExpression(String id) {
        name = id;
    }
    @Override
    public IValue evaluate(DictionaryADT<String, IValue> table, HeapADT<IValue> heap) throws StandardException {
        if (table.isDefined(name))
            return table.lookup(name);
        throw new StandardException(String.format("Variable name %s not declared.", name));
    }

    @Override
    public String toString() {
        return name;
    }

    @Override
    public IType typecheck(DictionaryADT<String, IType> typeEnv) throws StandardException {
        return typeEnv.lookup(name);
    }

}
