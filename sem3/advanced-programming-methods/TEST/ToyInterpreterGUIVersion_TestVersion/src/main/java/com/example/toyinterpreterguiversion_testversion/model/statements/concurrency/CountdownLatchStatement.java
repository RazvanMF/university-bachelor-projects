package com.example.toyinterpreterguiversion_testversion.model.statements.concurrency;

import com.example.toyinterpreterguiversion_testversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion_testversion.model.ProgramState;
import com.example.toyinterpreterguiversion_testversion.model.statements.IStatement;
import com.example.toyinterpreterguiversion_testversion.model.types.IType;
import com.example.toyinterpreterguiversion_testversion.model.types.IntType;
import com.example.toyinterpreterguiversion_testversion.model.values.IValue;
import com.example.toyinterpreterguiversion_testversion.model.values.IntValue;
import com.example.toyinterpreterguiversion_testversion.model.values.StringValue;
import com.example.toyinterpreterguiversion_testversion.utils.dictionary.DictionaryADT;
import com.example.toyinterpreterguiversion_testversion.utils.latchtable.LatchTableADT;
import com.example.toyinterpreterguiversion_testversion.utils.list.ListADT;
import com.example.toyinterpreterguiversion_testversion.utils.stack.StackADT;

import java.io.IOException;

public class CountdownLatchStatement implements IStatement {
    String latchKey;

    public CountdownLatchStatement(String latchKey) {
        this.latchKey = latchKey;
    }

    @Override
    public ProgramState execute(ProgramState state) throws StandardException, IOException {
        StackADT<IStatement> exeStack = state.getExeStack();
        DictionaryADT<String, IValue> symTable = state.getSymTable();
        ListADT<IValue> out = state.getOutput();

        IValue latchKeyLookup = symTable.lookup(latchKey);
        if (latchKeyLookup != null && latchKeyLookup.getType().equals(new IntType())) {
            int latchAddr = ((IntValue) latchKeyLookup).getValue();
            ProgramState.writeLock.lock();
            LatchTableADT<Integer> latchTable = ProgramState.getLatchTable();
            if (latchTable.isDefined(latchAddr)) {
                int remaining = latchTable.lookup(latchAddr);
                int ID = state.getPersonalID();
                if (remaining > 0) {
                    latchTable.update(latchAddr, remaining - 1);
                }
                ProgramState.writeLock.unlock();
                out.add(new StringValue(String.format("Program State ID %s invoked countdown of Latch %s",
                        ID, latchAddr)));
            }
            else {
                ProgramState.writeLock.unlock();
                throw new StandardException("Latch address not existent.");
            }
        }
        else
            throw new StandardException("Latch key not defined in SymTable or does not have type int.");
        return null;
    }

    @Override
    public DictionaryADT<String, IType> typecheck(DictionaryADT<String, IType> typeEnv) throws StandardException {
        if (!typeEnv.lookup(latchKey).equals(new IntType()))
            throw new StandardException("Latch address holder variable not of type int");
        return typeEnv;
    }

    @Override
    public String toString() {
        return "Countdown on Latch (" + latchKey + ")";
    }
}
