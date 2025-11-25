package com.example.toyinterpreterguiversion_testversion.model.statements.concurrency;

import com.example.toyinterpreterguiversion_testversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion_testversion.model.ProgramState;
import com.example.toyinterpreterguiversion_testversion.model.expressions.IExpression;
import com.example.toyinterpreterguiversion_testversion.model.statements.IStatement;
import com.example.toyinterpreterguiversion_testversion.model.types.IType;
import com.example.toyinterpreterguiversion_testversion.model.types.IntType;
import com.example.toyinterpreterguiversion_testversion.model.values.IValue;
import com.example.toyinterpreterguiversion_testversion.model.values.IntValue;
import com.example.toyinterpreterguiversion_testversion.utils.dictionary.DictionaryADT;
import com.example.toyinterpreterguiversion_testversion.utils.latchtable.LatchTableADT;

import java.io.IOException;

public class CreateLatchStatement implements IStatement {
    String latchKey;
    IExpression timeout;

    public CreateLatchStatement(String latchKey, IExpression timeout) {
        this.latchKey = latchKey;
        this.timeout = timeout;
    }

    @Override
    public ProgramState execute(ProgramState state) throws StandardException, IOException {
        DictionaryADT<String, IValue> symTable = state.getSymTable();
        IValue timeoutRes = timeout.evaluate(symTable, state.getHeap());
        if (timeoutRes != null && timeoutRes.getType().equals(new IntType())) {
            int timeoutVal = ((IntValue) timeoutRes).getValue();
            ProgramState.writeLock.lock();
            LatchTableADT<Integer> latchTable = ProgramState.getLatchTable();
            int addr = latchTable.put(timeoutVal);
            if (symTable.isDefined(latchKey)) {
                symTable.update(latchKey, new IntValue(addr));
            }
            else {
                ProgramState.writeLock.unlock();
                throw new StandardException("latch holder does not exist inside symbol table.");
            }
            ProgramState.writeLock.unlock();
        }
        else
            throw new StandardException("timeout variable expected to be of type int");

        return null;
    }

    @Override
    public DictionaryADT<String, IType> typecheck(DictionaryADT<String, IType> typeEnv) throws StandardException {
        IType assignee = typeEnv.lookup(latchKey);
        IType maxLatchHoldersType = timeout.typecheck(typeEnv);

        if (!assignee.equals(new IntType()))
            throw new StandardException("Assignee in symTable not of type int");
        if (!maxLatchHoldersType.equals(new IntType()))
            throw new StandardException("Timeout for latch not of type int");

        return typeEnv;
    }

    @Override
    public String toString() {
        return String.format("Create Latch in (%s), which expects (%s) threads", latchKey, timeout);
    }
}
