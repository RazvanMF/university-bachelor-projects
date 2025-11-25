package com.example.toyinterpreterguiversion.view.commands;

import com.example.toyinterpreterguiversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion.model.expressions.ValueExpression;
import com.example.toyinterpreterguiversion.model.expressions.VariableLookupExpression;
import com.example.toyinterpreterguiversion.model.statements.*;
import com.example.toyinterpreterguiversion.model.types.BoolType;
import com.example.toyinterpreterguiversion.model.types.IntType;
import com.example.toyinterpreterguiversion.model.values.IntValue;

import java.io.IOException;

public class Pr1Command extends Command{
    public Pr1Command(String k, String v) {
        super(k, v);
    }

    @Override
    public void create() throws StandardException, IOException, InterruptedException {
        IStatement ex1= new CompoundStatement(new VariableDeclarationStatement("v",new IntType()),
                new CompoundStatement(new AssignStatement("v", new ValueExpression(new IntValue(2))),
                        new PrintStatement(new VariableLookupExpression("v"))));

        program = ex1;
        //programExecutor(ex1);
    }

    public static IStatement programStatement() {
        IStatement ex1= new CompoundStatement(new VariableDeclarationStatement("v",new IntType()),
                new CompoundStatement(new AssignStatement("v", new ValueExpression(new IntValue(2))),
                        new PrintStatement(new VariableLookupExpression("v"))));
        return ex1;
    }
}
