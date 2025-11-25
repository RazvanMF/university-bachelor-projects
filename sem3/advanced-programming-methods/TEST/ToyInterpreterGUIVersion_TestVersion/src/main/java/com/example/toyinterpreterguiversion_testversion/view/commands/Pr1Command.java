package com.example.toyinterpreterguiversion_testversion.view.commands;

import com.example.toyinterpreterguiversion_testversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion_testversion.model.expressions.ValueExpression;
import com.example.toyinterpreterguiversion_testversion.model.expressions.VariableLookupExpression;
import com.example.toyinterpreterguiversion_testversion.model.statements.*;
import com.example.toyinterpreterguiversion_testversion.model.statements.assignment.AssignStatement;
import com.example.toyinterpreterguiversion_testversion.model.statements.io.PrintStatement;
import com.example.toyinterpreterguiversion_testversion.model.statements.io.VariableDeclarationStatement;
import com.example.toyinterpreterguiversion_testversion.model.types.IntType;
import com.example.toyinterpreterguiversion_testversion.model.values.IntValue;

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
}
