package com.example.toyinterpreterguiversion_testversion.model.statements;

import com.example.toyinterpreterguiversion_testversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion_testversion.model.ProgramState;
import com.example.toyinterpreterguiversion_testversion.model.types.IType;
import com.example.toyinterpreterguiversion_testversion.utils.dictionary.DictionaryADT;
import com.example.toyinterpreterguiversion_testversion.utils.stack.StackADT;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;
import java.util.stream.Stream;

public class MultiCompoundStatement implements IStatement {
    List<IStatement> statements;
    public MultiCompoundStatement(IStatement... args) {
        statements = Stream.of(args)
                .collect(Collectors.toList());
    }

    @Override
    public ProgramState execute(ProgramState state) throws StandardException, IOException {
        StackADT<IStatement> exeStack = state.getExeStack();
        statements.reversed()
                .forEach(exeStack::push);
        return null;
    }

    @Override
    public DictionaryADT<String, IType> typecheck(DictionaryADT<String, IType> typeEnv) throws StandardException {
        statements.forEach(stmt -> {
            try {
                stmt.typecheck(typeEnv);
            } catch (StandardException e) {
                throw new RuntimeException(e);
            }
        });
        return typeEnv;
    }

    @Override
    public String toString() {
        return statements.toString();
    }
}
