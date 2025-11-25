package com.example.toyinterpreterguiversion.view.commands;

import com.example.toyinterpreterguiversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion.model.expressions.ValueExpression;
import com.example.toyinterpreterguiversion.model.expressions.VariableLookupExpression;
import com.example.toyinterpreterguiversion.model.statements.*;
import com.example.toyinterpreterguiversion.model.types.BoolType;
import com.example.toyinterpreterguiversion.model.types.IntType;
import com.example.toyinterpreterguiversion.model.values.BoolValue;
import com.example.toyinterpreterguiversion.model.values.IntValue;

import java.io.IOException;

public class Pr3Command extends Command {
    public Pr3Command(String k, String v) {
        super(k, v);
    }

    @Override
    public void create() throws StandardException, IOException, InterruptedException {
        IStatement ex3 = new CompoundStatement(new VariableDeclarationStatement("a",new BoolType()),
                new CompoundStatement(new VariableDeclarationStatement("v", new IntType()),
                        new CompoundStatement(new AssignStatement("a", new ValueExpression(new BoolValue(true))),
                                new CompoundStatement(new IfStatement(new VariableLookupExpression("a"),
                                        new AssignStatement("v",new ValueExpression(new IntValue(2))),
                                        new AssignStatement("v", new ValueExpression(new IntValue(3)))),
                                        new PrintStatement(new VariableLookupExpression("v"))))));

        program = ex3;
        //programExecutor(ex3);
    }

    public static IStatement programStatement() {
        IStatement ex3 = new CompoundStatement(new VariableDeclarationStatement("a",new BoolType()),
                new CompoundStatement(new VariableDeclarationStatement("v", new IntType()),
                        new CompoundStatement(new AssignStatement("a", new ValueExpression(new BoolValue(true))),
                                new CompoundStatement(new IfStatement(new VariableLookupExpression("a"),
                                        new AssignStatement("v",new ValueExpression(new IntValue(2))),
                                        new AssignStatement("v", new ValueExpression(new IntValue(3)))),
                                        new PrintStatement(new VariableLookupExpression("v"))))));

        return ex3;
    }
}
