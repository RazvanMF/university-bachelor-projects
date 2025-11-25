package com.example.toyinterpreterguiversion.model.statements;

import com.example.toyinterpreterguiversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion.model.ProgramState;
import com.example.toyinterpreterguiversion.model.types.BoolType;
import com.example.toyinterpreterguiversion.model.types.IType;
import com.example.toyinterpreterguiversion.utils.DictionaryADT;
import com.example.toyinterpreterguiversion.utils.StackADT;

import java.io.IOException;

public class ForkStatement implements IStatement {
    IStatement statementToFork;

    public ForkStatement(IStatement sTF) {
        statementToFork = sTF;
    }

    @Override
    public ProgramState execute(ProgramState state) throws StandardException, IOException {
        StackADT<IStatement> forkedStack = new StackADT<>();
        ProgramState forked = new ProgramState(forkedStack, state.getSymTable().deepcopy(), state.getOutput(),
                state.getFileTable(), statementToFork);
        forked.setHeap(state.getHeap());
        return forked;
    }

    @Override
    public DictionaryADT<String, IType> typecheck(DictionaryADT<String, IType> typeEnv) throws StandardException {
        statementToFork.typecheck(typeEnv.deepcopy());
        return typeEnv;
    }

    @Override
    public String toString() {
        return "Fork the following: " + statementToFork.toString();
    }
}
