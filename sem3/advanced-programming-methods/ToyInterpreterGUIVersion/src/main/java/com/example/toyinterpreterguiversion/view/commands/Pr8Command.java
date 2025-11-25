package com.example.toyinterpreterguiversion.view.commands;

import com.example.toyinterpreterguiversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion.model.expressions.ArithmeticExpression;
import com.example.toyinterpreterguiversion.model.expressions.HeapReadingExpression;
import com.example.toyinterpreterguiversion.model.expressions.ValueExpression;
import com.example.toyinterpreterguiversion.model.expressions.VariableLookupExpression;
import com.example.toyinterpreterguiversion.model.statements.*;
import com.example.toyinterpreterguiversion.model.types.IntType;
import com.example.toyinterpreterguiversion.model.types.ReferenceType;
import com.example.toyinterpreterguiversion.model.values.IntValue;

import java.io.IOException;

public class Pr8Command extends Command {
    public Pr8Command(String k, String v) {
        super(k, v);
    }

    @Override
    public void create() throws StandardException, IOException, InterruptedException {
        //v = 10
        //fork (v = v - 1, v = v - 1, print(v))
        //sleep(10)
        //print(v * 10)
        IStatement line1 = new VariableDeclarationStatement("v", new IntType());
        IStatement line2 = new AssignStatement("v", new ValueExpression(new IntValue(10)));

        IStatement forkline1 = new AssignStatement("v", new ArithmeticExpression('-',
                new VariableLookupExpression("v"), new ValueExpression(new IntValue(1))));
        IStatement forkline2 = new AssignStatement("v", new ArithmeticExpression('-',
                new VariableLookupExpression("v"), new ValueExpression(new IntValue(1))));
        IStatement forkline3 = new PrintStatement(new VariableLookupExpression("v"));
        IStatement forkProgram = new CompoundStatement(forkline1,
                new CompoundStatement(forkline2, forkline3));

        IStatement line3 = new ForkStatement(forkProgram);
        IStatement line4 = new SleepStatement(new IntValue(10));
        IStatement line5 = new PrintStatement(new ArithmeticExpression('*',
                new VariableLookupExpression("v"), new ValueExpression(new IntValue(10))));

        IStatement ex8 = new CompoundStatement(line1,
                new CompoundStatement(line2,
                        new CompoundStatement(line3,
                                new CompoundStatement(line4, line5))));
        program = ex8;
        //programExecutor(ex8);
    }

    public static IStatement programStatement() throws StandardException {
        IStatement line1 = new VariableDeclarationStatement("v", new IntType());
        IStatement line2 = new AssignStatement("v", new ValueExpression(new IntValue(10)));

        IStatement forkline1 = new AssignStatement("v", new ArithmeticExpression('-',
                new VariableLookupExpression("v"), new ValueExpression(new IntValue(1))));
        IStatement forkline2 = new AssignStatement("v", new ArithmeticExpression('-',
                new VariableLookupExpression("v"), new ValueExpression(new IntValue(1))));
        IStatement forkline3 = new PrintStatement(new VariableLookupExpression("v"));
        IStatement forkProgram = new CompoundStatement(forkline1,
                new CompoundStatement(forkline2, forkline3));

        IStatement line3 = new ForkStatement(forkProgram);
        IStatement line4 = new SleepStatement(new IntValue(10));
        IStatement line5 = new PrintStatement(new ArithmeticExpression('*',
                new VariableLookupExpression("v"), new ValueExpression(new IntValue(10))));

        IStatement ex8 = new CompoundStatement(line1,
                new CompoundStatement(line2,
                        new CompoundStatement(line3,
                                new CompoundStatement(line4, line5))));
        return ex8;
    }
}
