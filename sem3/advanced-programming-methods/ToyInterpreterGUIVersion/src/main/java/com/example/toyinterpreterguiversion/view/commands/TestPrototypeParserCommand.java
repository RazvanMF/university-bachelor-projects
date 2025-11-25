package com.example.toyinterpreterguiversion.view.commands;

import com.example.toyinterpreterguiversion.controller.Controller;
import com.example.toyinterpreterguiversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion.extras.PrototypeParser;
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

public class TestPrototypeParserCommand extends Command {
    String fileName;
    public TestPrototypeParserCommand(String k, String v, String fN) {
        super(k, v);
        fileName = fN;
    }

    @Override
    public void create() throws StandardException, IOException, InterruptedException {
        StackADT<IStatement> exeStack = new StackADT<>();
        DictionaryADT<String, IValue> symTable = new DictionaryADT<>();
        ListADT<IValue> output = new ListADT<>();
        DictionaryADT<StringValue, BufferedReader> fileTable = new DictionaryADT<>();

        PrototypeParser tester = new PrototypeParser();
        IStatement text = tester.fileToStatement(fileName);

        ProgramState program = new ProgramState(exeStack, symTable, output, fileTable, text);

        MemRepository memrepo = new MemRepository("log.txt");
        memrepo.add(program);
        Controller app = new Controller(memrepo);

        app.allSteps();


    }
}
