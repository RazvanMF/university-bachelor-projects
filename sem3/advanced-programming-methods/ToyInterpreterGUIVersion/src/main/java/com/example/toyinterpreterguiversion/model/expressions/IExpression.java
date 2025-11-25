package com.example.toyinterpreterguiversion.model.expressions;

import com.example.toyinterpreterguiversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion.model.types.IType;
import com.example.toyinterpreterguiversion.model.values.IValue;
import com.example.toyinterpreterguiversion.utils.DictionaryADT;
import com.example.toyinterpreterguiversion.utils.HeapADT;

public interface IExpression {
    IValue evaluate(DictionaryADT<String, IValue> table, HeapADT<IValue> heap) throws StandardException;

    // expressions work mostly w/ values and types, so the type checker will return a type;
    IType typecheck(DictionaryADT<String, IType> typeEnv) throws StandardException;
}
