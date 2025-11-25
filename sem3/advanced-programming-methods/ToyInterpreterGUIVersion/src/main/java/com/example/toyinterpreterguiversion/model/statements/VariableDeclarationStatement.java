package com.example.toyinterpreterguiversion.model.statements;

import com.example.toyinterpreterguiversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion.model.ProgramState;
import com.example.toyinterpreterguiversion.model.types.IType;
import com.example.toyinterpreterguiversion.model.values.IValue;
import com.example.toyinterpreterguiversion.utils.DictionaryADT;

public class VariableDeclarationStatement implements IStatement {
    IType type;
    String name;

    public VariableDeclarationStatement(String id, IType ty) {
        name = id; type = ty;
    }

    @Override
    public String toString() {
        return String.format("%s %s", type.toString(), name);
    }

    @Override
    public ProgramState execute(ProgramState state) throws StandardException {
        DictionaryADT<String, IValue> symTable = state.getSymTable();
        if (!symTable.isDefined(name))
            symTable.put(name, type.defaultValue());
        else throw new StandardException(String.format("Variable %s already declared.", name));
        //return state;
        return null;
    }

    @Override
    public DictionaryADT<String, IType> typecheck(DictionaryADT<String, IType> typeEnv) throws StandardException {
        typeEnv.put(name, type);
        return typeEnv;
    }
}
