package com.example.toyinterpreterguiversion_testversion.model.expressions;

import com.example.toyinterpreterguiversion_testversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion_testversion.model.types.IType;
import com.example.toyinterpreterguiversion_testversion.model.values.IValue;
import com.example.toyinterpreterguiversion_testversion.utils.dictionary.DictionaryADT;
import com.example.toyinterpreterguiversion_testversion.utils.heap.HeapADT;

public interface IExpression {
    IValue evaluate(DictionaryADT<String, IValue> table, HeapADT<IValue> heap) throws StandardException;

    // expressions work mostly w/ values and types, so the type checker will return a type;
    IType typecheck(DictionaryADT<String, IType> typeEnv) throws StandardException;
}
