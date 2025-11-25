package com.example.toyinterpreterguiversion.view.commands;

import com.example.toyinterpreterguiversion.controller.Controller;
import com.example.toyinterpreterguiversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion.model.ProgramState;
import com.example.toyinterpreterguiversion.model.statements.IStatement;
import com.example.toyinterpreterguiversion.model.values.IValue;
import com.example.toyinterpreterguiversion.model.values.StringValue;
import com.example.toyinterpreterguiversion.storage.MemRepository;
import com.example.toyinterpreterguiversion.utils.DictionaryADT;
import com.example.toyinterpreterguiversion.utils.ListADT;
import com.example.toyinterpreterguiversion.utils.StackADT;

import java.io.BufferedReader;
import java.io.IOException;

public abstract class Command {
    private String key, description;
    protected IStatement program;
    public Command(String k, String v) {
        key = k; description = v;
    }

    public abstract void create() throws StandardException, IOException, InterruptedException;
    public String getKey() {
        return key;
    }
    public String getDescription() {
        return description;
    }

    protected void programExecutor(IStatement ex) throws StandardException, IOException, InterruptedException {
        StackADT<IStatement> exeStack = new StackADT<IStatement>();
        DictionaryADT<String, IValue> symTable = new DictionaryADT<String, IValue>();
        ListADT<IValue> output = new ListADT<IValue>();
        DictionaryADT<StringValue, BufferedReader> fileTable = new DictionaryADT<StringValue, BufferedReader>();
        ProgramState exercise = new ProgramState(exeStack, symTable, output, fileTable, ex);

        MemRepository memrepo = new MemRepository("log.txt");
        memrepo.add(exercise);
        Controller app = new Controller(memrepo);

        app.allSteps();
        for (String logelem : exercise.showLog()) {
            System.out.println(logelem);
        }
    }
}
