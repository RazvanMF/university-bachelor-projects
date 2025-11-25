package com.example.toyinterpreterguiversion.model.statements;

import com.example.toyinterpreterguiversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion.model.ProgramState;
import com.example.toyinterpreterguiversion.model.expressions.IExpression;
import com.example.toyinterpreterguiversion.model.types.IType;
import com.example.toyinterpreterguiversion.model.values.IValue;
import com.example.toyinterpreterguiversion.utils.DictionaryADT;
import com.example.toyinterpreterguiversion.utils.ListADT;

public class PrintStatement implements IStatement{
    IExpression expr;
    public PrintStatement(IExpression e) {
        expr = e;
    }

    @Override
    public String toString() {
        return String.format("print(%s)", expr.toString());
    }

    @Override
    public ProgramState execute(ProgramState state) throws StandardException {
        ListADT<IValue> output = state.getOutput();
        output.add(expr.evaluate(state.getSymTable(), state.getHeap()));
        //return state;
        return null;
    }

    @Override
    public DictionaryADT<String, IType> typecheck(DictionaryADT<String, IType> typeEnv) throws StandardException {
        expr.typecheck(typeEnv);
        return typeEnv;
    }

}
