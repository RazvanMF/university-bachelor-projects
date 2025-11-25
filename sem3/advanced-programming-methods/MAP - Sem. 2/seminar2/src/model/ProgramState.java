package model;

import model.statements.IStatement;
import model.types.IType;
import model.types.IValue;
import utils.ExeStack;
import utils.IStack;
import utils.Output;
import utils.SymTable;

public class ProgramState {
    ExeStack<IStatement> exeStack;
    SymTable<String, IValue> symTable;
    Output<IValue> output;

    IStatement originalProgram;

    public ProgramState(ExeStack<IStatement> stk, SymTable<String, IValue> symtbl, Output<IValue> out, IStatement prg) {
        exeStack = stk;
        symTable = symtbl;
        output = out;
        //originalProgram = deepCopy(prg);
        exeStack.push(prg);
    }

    public ExeStack<IStatement> getExeStack() {
        return exeStack;
    }

    public void setExeStack(ExeStack<IStatement> exeStack) {
        this.exeStack = exeStack;
    }

    public SymTable<String, IValue> getSymTable() {
        return symTable;
    }

    public void setSymTable(SymTable<String, IValue> symTable) {
        this.symTable = symTable;
    }

    public Output<IValue> getOutput() {
        return output;
    }

    public void setOutput(Output<IValue> output) {
        this.output = output;
    }

    @Override
    public String toString() {
        return "ProgramState{" + "exeStack = " + exeStack +
                ", symTable = " + symTable + ", output = " + output + "}";
    }

}
