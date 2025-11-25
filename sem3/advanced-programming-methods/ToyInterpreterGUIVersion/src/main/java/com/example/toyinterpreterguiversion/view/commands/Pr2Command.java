package com.example.toyinterpreterguiversion.view.commands;

import com.example.toyinterpreterguiversion.model.statements.CompoundStatement;
import com.example.toyinterpreterguiversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion.model.expressions.ArithmeticExpression;
import com.example.toyinterpreterguiversion.model.expressions.ValueExpression;
import com.example.toyinterpreterguiversion.model.expressions.VariableLookupExpression;
import com.example.toyinterpreterguiversion.model.statements.*;
import com.example.toyinterpreterguiversion.model.types.IntType;
import com.example.toyinterpreterguiversion.model.values.IntValue;

import java.io.IOException;

public class Pr2Command extends Command {
    public Pr2Command(String k, String v) {
        super(k, v);
    }

    @Override
    public void create() throws StandardException, IOException, InterruptedException {
        IStatement ex2 = new CompoundStatement(new VariableDeclarationStatement("a",new IntType()),
                new CompoundStatement(new VariableDeclarationStatement("b",new IntType()),
                        new CompoundStatement(new AssignStatement("a", new ArithmeticExpression('+',
                                new ValueExpression(new IntValue(2)),
                                new ArithmeticExpression('*',new ValueExpression(new IntValue(3)),
                                        new ValueExpression(new IntValue(5))))),
                                new CompoundStatement(new AssignStatement("b",new ArithmeticExpression('+',
                                        new VariableLookupExpression("a"),
                                        new ValueExpression(new IntValue(1)))),
                                        new PrintStatement(new VariableLookupExpression("b"))))));

        program = ex2;
        //programExecutor(ex2);
    }

    public static IStatement programStatement() {
        IStatement ex2 = new CompoundStatement(new VariableDeclarationStatement("a",new IntType()),
                new CompoundStatement(new VariableDeclarationStatement("b",new IntType()),
                        new CompoundStatement(new AssignStatement("a", new ArithmeticExpression('+',
                                new ValueExpression(new IntValue(2)),
                                new ArithmeticExpression('*',new ValueExpression(new IntValue(3)),
                                        new ValueExpression(new IntValue(5))))),
                                new CompoundStatement(new AssignStatement("b",new ArithmeticExpression('+',
                                        new VariableLookupExpression("a"),
                                        new ValueExpression(new IntValue(1)))),
                                        new PrintStatement(new VariableLookupExpression("b"))))));
        return ex2;
    }
}
