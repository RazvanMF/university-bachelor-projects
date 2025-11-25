package com.example.toyinterpreterguiversion_testversion.model.statements.procedures;

import com.example.toyinterpreterguiversion_testversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion_testversion.model.ProgramState;
import com.example.toyinterpreterguiversion_testversion.model.statements.IStatement;
import com.example.toyinterpreterguiversion_testversion.model.types.IType;
import com.example.toyinterpreterguiversion_testversion.model.values.IValue;
import com.example.toyinterpreterguiversion_testversion.utils.dictionary.DictionaryADT;
import com.example.toyinterpreterguiversion_testversion.utils.stack.StackADT;

import java.io.IOException;

public class ReturnStatement implements IStatement {
    @Override
    public ProgramState execute(ProgramState state) throws StandardException, IOException {
        StackADT<DictionaryADT<String, IValue>> symTableStack = state.getSymTableStack();
        symTableStack.pop();
        return null;
    }

    @Override
    public DictionaryADT<String, IType> typecheck(DictionaryADT<String, IType> typeEnv) throws StandardException {
        return typeEnv;
    }

    @Override
    public String toString() {
        return "return";
    }
}
