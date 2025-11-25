package com.example.toyinterpreterguiversion.model.statements;

import com.example.toyinterpreterguiversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion.model.ProgramState;
import com.example.toyinterpreterguiversion.model.types.IType;
import com.example.toyinterpreterguiversion.model.values.IValue;
import com.example.toyinterpreterguiversion.model.values.IntValue;
import com.example.toyinterpreterguiversion.utils.DictionaryADT;
import com.example.toyinterpreterguiversion.utils.StackADT;

import java.io.IOException;

public class SleepStatement implements IStatement {
    IntValue stepsToSleep;
    //int stepsToSleep;
    public SleepStatement (IntValue sTS) {
        stepsToSleep = sTS;
    }

    @Override
    public ProgramState execute(ProgramState state) throws StandardException, IOException {
        StackADT<IStatement> exeStack = state.getExeStack();
        if (stepsToSleep.getValue() > 0) {
            exeStack.push(new SleepStatement(new IntValue(stepsToSleep.getValue() - 1)));
        }
        return null;
    }

    @Override
    public DictionaryADT<String, IType> typecheck(DictionaryADT<String, IType> typeEnv) throws StandardException {
        return typeEnv;
    }

    @Override
    public String toString() {
        return String.format("sleep(%d)", stepsToSleep.getValue());
    }
}
