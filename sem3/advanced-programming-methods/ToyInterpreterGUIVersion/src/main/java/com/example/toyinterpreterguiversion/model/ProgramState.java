package com.example.toyinterpreterguiversion.model;

import com.example.toyinterpreterguiversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion.extras.StackDisplayer;
import com.example.toyinterpreterguiversion.model.statements.CompoundStatement;
import com.example.toyinterpreterguiversion.model.statements.IStatement;
import com.example.toyinterpreterguiversion.model.values.IValue;
import com.example.toyinterpreterguiversion.model.values.StringValue;
import com.example.toyinterpreterguiversion.utils.DictionaryADT;
import com.example.toyinterpreterguiversion.utils.HeapADT;
import com.example.toyinterpreterguiversion.utils.ListADT;
import com.example.toyinterpreterguiversion.utils.StackADT;

import java.io.BufferedReader;
import java.io.IOException;
import java.util.ArrayList;

public class ProgramState {
    static int id = 0;
    int personalID;

    private int stackUsage = 1; //0 - normal, 1 - decomposed

    StackADT<IStatement> exeStack;
    DictionaryADT<String, IValue> symTable;
    ListADT<IValue> output;
    DictionaryADT<StringValue, BufferedReader> fileTable;
    ArrayList<String> log;
    HeapADT<IValue> heap;

    //IStatement originalProgram;

    public ProgramState(StackADT<IStatement> stk, DictionaryADT<String, IValue> symtbl, ListADT<IValue> out,
                        DictionaryADT<StringValue, BufferedReader> fltbl, IStatement prg) {
        personalID = manageID();

        exeStack = stk;
        symTable = symtbl;
        output = out;
        fileTable = fltbl;
        //originalProgram = deepCopy(prg);
        log = new ArrayList<String>();
        heap = new HeapADT<>();

        if (stackUsage == 0)
            exeStack.push(prg);
        else {
            StackDisplayer stackDecomposer = new StackDisplayer((CompoundStatement) prg);
            exeStack = stackDecomposer.decompose();
        }
    }

    public void addToLog(String message) {
        log.add(message);
    }

    public ArrayList<String> showLog() {
        return log;
    }

    public StackADT<IStatement> getExeStack() {
        return exeStack;
    }

    public void setExeStack(StackADT<IStatement> exeStack) {
        this.exeStack = exeStack;
    }

    public DictionaryADT<String, IValue> getSymTable() {
        return symTable;
    }

    public void setSymTable(DictionaryADT<String, IValue> symTable) {
        this.symTable = symTable;
    }

    public ListADT<IValue> getOutput() {
        return output;
    }

    public void setOutput(ListADT<IValue> output) {
        this.output = output;
    }

    public DictionaryADT<StringValue, BufferedReader> getFileTable() {
        return fileTable;
    }

    public void setFileTable(DictionaryADT<StringValue, BufferedReader> fileTable) {
        this.fileTable = fileTable;
    }

    public HeapADT<IValue> getHeap() {return heap;}

    public void setHeap(HeapADT<IValue> heap) {this.heap = heap;}

    @Override
    public String toString() {
        return String.format("Program State %d", personalID);
    }
    public boolean isNotCompleted() {
        return !(exeStack.isEmpty());
    }

    public ProgramState oneStep() throws StandardException, IOException {
        if (exeStack.isEmpty())
            throw new StandardException("Program State Stack is empty");

        IStatement statement = exeStack.pop();
        return statement.execute(this);
    }

    synchronized static int manageID() {
        id++;
        return id - 1;
    }

    public int getPersonalID() {
        return personalID;
    }

    public static void reseedIDs() {
        id = 0;
    }


}
