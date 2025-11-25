package com.example.toyinterpreterguiversion.model.statements;

import com.example.toyinterpreterguiversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion.model.ProgramState;
import com.example.toyinterpreterguiversion.model.types.IType;
import com.example.toyinterpreterguiversion.utils.DictionaryADT;

import java.io.IOException;

public interface IStatement {
    ProgramState execute(ProgramState state) throws StandardException, IOException;
    // statements add expressions to the program, so we'll work with the typeEnv 
    DictionaryADT<String, IType> typecheck(DictionaryADT<String, IType> typeEnv) throws StandardException;
}
