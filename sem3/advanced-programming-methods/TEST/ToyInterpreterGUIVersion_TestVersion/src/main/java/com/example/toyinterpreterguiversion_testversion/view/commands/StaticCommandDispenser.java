package com.example.toyinterpreterguiversion_testversion.view.commands;

import com.example.toyinterpreterguiversion_testversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion_testversion.model.expressions.*;
import com.example.toyinterpreterguiversion_testversion.model.statements.CompoundStatement;
import com.example.toyinterpreterguiversion_testversion.model.statements.IStatement;
import com.example.toyinterpreterguiversion_testversion.model.statements.MultiCompoundStatement;
import com.example.toyinterpreterguiversion_testversion.model.statements.assignment.AssignStatement;
import com.example.toyinterpreterguiversion_testversion.model.statements.assignment.ConditionalAssignment;
import com.example.toyinterpreterguiversion_testversion.model.statements.concurrency.*;
import com.example.toyinterpreterguiversion_testversion.model.statements.file_operations.CloseRFileStatement;
import com.example.toyinterpreterguiversion_testversion.model.statements.file_operations.OpenRFileStatement;
import com.example.toyinterpreterguiversion_testversion.model.statements.file_operations.ReadFileStatement;
import com.example.toyinterpreterguiversion_testversion.model.statements.heap.HeapAllocationStatement;
import com.example.toyinterpreterguiversion_testversion.model.statements.heap.HeapWritingStatement;
import com.example.toyinterpreterguiversion_testversion.model.statements.io.PrintStatement;
import com.example.toyinterpreterguiversion_testversion.model.statements.io.VariableDeclarationStatement;
import com.example.toyinterpreterguiversion_testversion.model.statements.logic.IfStatement;
import com.example.toyinterpreterguiversion_testversion.model.statements.logic.NoStatement;
import com.example.toyinterpreterguiversion_testversion.model.statements.loops.WhileStatement;
import com.example.toyinterpreterguiversion_testversion.model.statements.procedures.ProcedureDeclarationStatement;
import com.example.toyinterpreterguiversion_testversion.model.statements.procedures.ProcedureExecutionStatement;
import com.example.toyinterpreterguiversion_testversion.model.statements.wait_operations.SleepStatement;
import com.example.toyinterpreterguiversion_testversion.model.types.BoolType;
import com.example.toyinterpreterguiversion_testversion.model.types.IntType;
import com.example.toyinterpreterguiversion_testversion.model.types.ReferenceType;
import com.example.toyinterpreterguiversion_testversion.model.types.StringType;
import com.example.toyinterpreterguiversion_testversion.model.values.BoolValue;
import com.example.toyinterpreterguiversion_testversion.model.values.IntValue;
import com.example.toyinterpreterguiversion_testversion.model.values.StringValue;
import com.example.toyinterpreterguiversion_testversion.utils.list.ListADT;

public class StaticCommandDispenser {
    public static IStatement simplestProgramStatement() {
        IStatement ex0 = new PrintStatement(new ValueExpression(new StringValue("Hello World!")));
        return ex0;
    }
    public static IStatement basicProgramStatement() {
        IStatement ex1= new CompoundStatement(new VariableDeclarationStatement("v",new IntType()),
                new CompoundStatement(new AssignStatement("v", new ValueExpression(new IntValue(2))),
                        new PrintStatement(new VariableLookupExpression("v"))));
        return ex1;
    }

    public static IStatement intermediateProgramStatement() {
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

    public static IStatement ifTestProgramStatement() {
        IStatement ex3 = new CompoundStatement(new VariableDeclarationStatement("a",new BoolType()),
                new CompoundStatement(new VariableDeclarationStatement("v", new IntType()),
                        new CompoundStatement(new AssignStatement("a", new ValueExpression(new BoolValue(true))),
                                new CompoundStatement(new IfStatement(new VariableLookupExpression("a"),
                                        new AssignStatement("v",new ValueExpression(new IntValue(2))),
                                        new AssignStatement("v", new ValueExpression(new IntValue(3)))),
                                        new PrintStatement(new VariableLookupExpression("v"))))));

        return ex3;
    }

    public static IStatement fileOperationsProgramStatement() {
        IStatement line1 = new VariableDeclarationStatement("varf", new StringType());
        IStatement line2 = new AssignStatement("varf", new ValueExpression(new StringValue("test.in")));
        IStatement line3 = new OpenRFileStatement(new VariableLookupExpression("varf"));
        IStatement line4 = new VariableDeclarationStatement("varc", new IntType());
        IStatement line5 = new CompoundStatement(new ReadFileStatement(new VariableLookupExpression("varf"), "varc"),
                new PrintStatement(new VariableLookupExpression("varc")));
        IStatement line6 = new CompoundStatement(new ReadFileStatement(new VariableLookupExpression("varf"), "varc"),
                new PrintStatement(new VariableLookupExpression("varc")));
        IStatement line7 = new CloseRFileStatement(new VariableLookupExpression("varf"));
        IStatement line8 = new NoStatement();

        IStatement ex4 = new CompoundStatement(line1,
                new CompoundStatement(line2,
                        new CompoundStatement(line3,
                                new CompoundStatement(line4,
                                        new CompoundStatement(line5,
                                                new CompoundStatement(line6, line7))))));

        return ex4;
    }

    public static IStatement heapOperationsProgramStatement() {
        IStatement line1 = new VariableDeclarationStatement("v", new ReferenceType(new IntType()));
        IStatement line2 = new HeapAllocationStatement("v", new ValueExpression(new IntValue(20)));
        IStatement line3 = new PrintStatement(new HeapReadingExpression(new VariableLookupExpression("v")));

        IStatement line4 = new VariableDeclarationStatement("a", new ReferenceType(new ReferenceType(new IntType())));
        IStatement line5 = new HeapAllocationStatement("a", new VariableLookupExpression("v"));

        IStatement line6 = new VariableDeclarationStatement("r", new ReferenceType(new ReferenceType(new ReferenceType(new IntType()))));
        IStatement line7 = new HeapAllocationStatement("r", new VariableLookupExpression("a"));

        IStatement line8 = new HeapWritingStatement("v", new ValueExpression(new IntValue(40)));
        IStatement line9 = new PrintStatement(new HeapReadingExpression(new VariableLookupExpression("v")));
        IStatement line10 = new PrintStatement(new HeapReadingExpression(new VariableLookupExpression("a")));
        IStatement line11 = new PrintStatement(new HeapReadingExpression(new HeapReadingExpression(new VariableLookupExpression("a"))));

        IStatement ex5 = new CompoundStatement(line1,
                new CompoundStatement(line2,
                        new CompoundStatement(line3,
                                new CompoundStatement(line4,
                                        new CompoundStatement(line5,
                                                new CompoundStatement(line6,
                                                        new CompoundStatement(line7,
                                                                new CompoundStatement(line8,
                                                                        new CompoundStatement(line9,
                                                                                new CompoundStatement(line10, line11))))))))));
        return ex5;
    }

    public static IStatement whileTestProgramStatement() {
        IStatement line1 = new VariableDeclarationStatement("v", new IntType());
        IStatement line2 = new AssignStatement("v", new ValueExpression(new IntValue(4)));
        IStatement whilebracket = new CompoundStatement(
                new PrintStatement(new VariableLookupExpression("v")),
                new AssignStatement("v", new ArithmeticExpression('-', new VariableLookupExpression("v"), new ValueExpression(new IntValue(1)))));
        IStatement line3 = new WhileStatement(new RelationalExpression(">", new VariableLookupExpression("v"), new ValueExpression(new IntValue(0))), whilebracket);
        IStatement line4 = new PrintStatement(new VariableLookupExpression("v"));


        IStatement ex6 = new CompoundStatement(line1,
                new CompoundStatement(line2,
                        new CompoundStatement(line3, line4)));

        return ex6;
    }

    public static IStatement forkTestProgramStatement() throws StandardException {
        IStatement line1 = new VariableDeclarationStatement("v", new IntType());
        IStatement line2 = new VariableDeclarationStatement("a", new ReferenceType(new IntType()));
        IStatement line3 = new AssignStatement("v", new ValueExpression(new IntValue(10)));
        IStatement line4 = new HeapAllocationStatement("a", new ValueExpression(new IntValue(22)));

        IStatement forkline1 = new HeapWritingStatement("a", new ValueExpression(new IntValue(30)));
        IStatement forkline2 = new AssignStatement("v", new ValueExpression(new IntValue(32)));
        IStatement forkline3 = new PrintStatement(new VariableLookupExpression("v"));
        IStatement forkline4 = new PrintStatement(new HeapReadingExpression(new VariableLookupExpression("a")));
        IStatement line5 = new ForkStatement(new CompoundStatement(forkline1,
                new CompoundStatement(forkline2,
                        new CompoundStatement(forkline3, forkline4))));

        IStatement line6 = new PrintStatement(new VariableLookupExpression("v"));
        IStatement line7 = new PrintStatement(new HeapReadingExpression(new VariableLookupExpression("a")));

        IStatement ex7 = new CompoundStatement(line1,
                new CompoundStatement(line2,
                        new CompoundStatement(line3,
                                new CompoundStatement(line4,
                                        new CompoundStatement(line5,
                                                new CompoundStatement(line6, line7))))));
        return ex7;
    }

    public static IStatement sleepTestProgramStatement() throws StandardException {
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

    public static IStatement procedureTestProgramStatement() throws StandardException {
        //procedure sum(a,b) v=a+b;print(v)
        //procedure product(a,b) v=a*b;print(v)
        //and the main program is
        //v=2;w=5;call sum(v*10,w);print(v);
        //fork(call product(v,w);
        //fork(call sum(v,w)))

        IStatement sumLine1 = new VariableDeclarationStatement("v", new IntType());
        IStatement sumLine2 = new AssignStatement("v", new ArithmeticExpression('+',
                new VariableLookupExpression("a"), new VariableLookupExpression("b")));
        IStatement sumLine3 = new PrintStatement(new VariableLookupExpression("v"));
        IStatement sumBody = new CompoundStatement(sumLine1, new CompoundStatement(sumLine2, sumLine3));

        IStatement prodLine1 = new VariableDeclarationStatement("v", new IntType());
        IStatement prodLine2 = new AssignStatement("v", new ArithmeticExpression('*',
                new VariableLookupExpression("a"), new VariableLookupExpression("b")));
        IStatement prodLine3 = new PrintStatement(new VariableLookupExpression("v"));
        IStatement prodBody = new CompoundStatement(prodLine1, new CompoundStatement(prodLine2, prodLine3));

        ListADT<String> variables = new ListADT<>();
        variables.add("a"); variables.add("b");
        IStatement sumDeclare = new ProcedureDeclarationStatement("sum", variables, sumBody);
        IStatement prodDeclare = new ProcedureDeclarationStatement("prod", variables, prodBody);

        IStatement line1 = new VariableDeclarationStatement("v", new IntType());
        IStatement line2 = new AssignStatement("v", new ValueExpression(new IntValue(2)));
        IStatement line3 = new VariableDeclarationStatement("w", new IntType());
        IStatement line4 = new AssignStatement("w", new ValueExpression(new IntValue(5)));

        ListADT<IExpression> sumparams = new ListADT<>();
        sumparams.add(new ArithmeticExpression('*',
                new VariableLookupExpression("v"), new ValueExpression(new IntValue(10))));
        sumparams.add(new VariableLookupExpression("w"));

        IStatement line5 = new ProcedureExecutionStatement("sum", sumparams);
        IStatement line6 = new PrintStatement(new VariableLookupExpression("v"));

        ListADT<IExpression> sumforkparams = new ListADT<>();
        sumforkparams.add(new VariableLookupExpression("v"));
        sumforkparams.add(new VariableLookupExpression("w"));
        IStatement forkbody1 = new ProcedureExecutionStatement("sum", sumforkparams);
        IStatement line7 = new ForkStatement(forkbody1);

        ListADT<IExpression> prodforkparams = new ListADT<>();
        prodforkparams.add(new VariableLookupExpression("v"));
        prodforkparams.add(new VariableLookupExpression("w"));
        IStatement forkbody2 = new ProcedureExecutionStatement("prod", prodforkparams);
        IStatement line8 = new ForkStatement(forkbody2);

        IStatement ex10 = new CompoundStatement(sumDeclare,
                new CompoundStatement(prodDeclare,
                        new CompoundStatement(line1,
                                new CompoundStatement(line2,
                                        new CompoundStatement(line3,
                                                new CompoundStatement(line4,
                                                        new CompoundStatement(line5,
                                                                new CompoundStatement(line6,
                                                                        new CompoundStatement(line7, line8)))))))));

        return ex10;
    }

    public static IStatement conditionalAssignmentTestProblem() {
        IStatement line1 = new VariableDeclarationStatement("a", new ReferenceType(new IntType()));
        IStatement line2 = new VariableDeclarationStatement("b", new ReferenceType(new IntType()));
        IStatement line3 = new VariableDeclarationStatement("v", new IntType());
        IStatement line4 = new HeapAllocationStatement("a", new ValueExpression(new IntValue(0)));
        IStatement line5 = new HeapAllocationStatement("b", new ValueExpression(new IntValue(0)));
        IStatement line6 = new HeapWritingStatement("a", new ValueExpression(new IntValue(1)));
        IStatement line7 = new HeapWritingStatement("b", new ValueExpression(new IntValue(2)));
        IStatement line8 = new ConditionalAssignment("v",
                new RelationalExpression(
                        "<",
                        new HeapReadingExpression(new VariableLookupExpression("a")),
                        new HeapReadingExpression(new VariableLookupExpression("b"))),
                new ValueExpression(new IntValue(100)),
                new ValueExpression(new IntValue(200))
        );
        IStatement line9 = new PrintStatement(new VariableLookupExpression("v"));
        IStatement line10 = new ConditionalAssignment("v",
                new RelationalExpression(
                        ">",
                        new ArithmeticExpression(
                                '-',
                                new HeapReadingExpression(new VariableLookupExpression("b")),
                                new ValueExpression(new IntValue(2))),
                        new HeapReadingExpression(new VariableLookupExpression("a"))),
                new ValueExpression(new IntValue(100)),
                new ValueExpression(new IntValue(200))
        );
        IStatement line11 = new PrintStatement(new VariableLookupExpression("v"));

        IStatement exTest1 = new CompoundStatement(line1,
                new CompoundStatement(line2,
                        new CompoundStatement(line3,
                                new CompoundStatement(line4,
                                        new CompoundStatement(line5,
                                                new CompoundStatement(line6,
                                                        new CompoundStatement(line7,
                                                                new CompoundStatement(line8,
                                                                        new CompoundStatement(line9,
                                                                                new CompoundStatement(line10, line11))))))))));

        return exTest1;
    }

    public static IStatement LatchTestProblem() {
        IStatement line1 = new VariableDeclarationStatement("v1", new ReferenceType(new IntType()));
        IStatement line2 = new VariableDeclarationStatement("v2", new ReferenceType(new IntType()));
        IStatement line3 = new VariableDeclarationStatement("v3", new ReferenceType(new IntType()));
        IStatement line4 = new VariableDeclarationStatement("cnt", new IntType());
        IStatement line5 = new HeapAllocationStatement("v1", new ValueExpression(new IntValue(2)));
        IStatement line6 = new HeapAllocationStatement("v2", new ValueExpression(new IntValue(3)));
        IStatement line7 = new HeapAllocationStatement("v3", new ValueExpression(new IntValue(4)));
        IStatement line8 = new CreateLatchStatement("cnt", new HeapReadingExpression(new VariableLookupExpression("v2")));


        IStatement fork1line1 = new HeapWritingStatement("v1",
                new ArithmeticExpression('*', new HeapReadingExpression(new VariableLookupExpression("v1")), new ValueExpression(new IntValue(10))));
        IStatement fork1line2 = new PrintStatement(new HeapReadingExpression(new VariableLookupExpression("v1")));
        IStatement fork1line3 = new CountdownLatchStatement("cnt");

        IStatement fork2line1 = new HeapWritingStatement("v2",
                new ArithmeticExpression('*', new HeapReadingExpression(new VariableLookupExpression("v2")), new ValueExpression(new IntValue(10))));
        IStatement fork2line2 = new PrintStatement(new HeapReadingExpression(new VariableLookupExpression("v2")));
        IStatement fork2line3 = new CountdownLatchStatement("cnt");

        IStatement fork3line1 = new HeapWritingStatement("v3",
                new ArithmeticExpression('*', new HeapReadingExpression(new VariableLookupExpression("v3")), new ValueExpression(new IntValue(10))));
        IStatement fork3line2 = new PrintStatement(new HeapReadingExpression(new VariableLookupExpression("v3")));
        IStatement fork3line3 = new CountdownLatchStatement("cnt");
        IStatement fork3 = new CompoundStatement(fork3line1,
                new CompoundStatement(fork3line2, fork2line3));

        IStatement fork2line4 = new ForkStatement(fork3);
        IStatement fork2 = new CompoundStatement(fork2line1,
                new CompoundStatement(fork2line2,
                        new CompoundStatement(fork2line3, fork2line4)));

        IStatement fork1line4 = new ForkStatement(fork2);
        IStatement fork1 = new CompoundStatement(fork1line1,
                new CompoundStatement(fork1line2,
                        new CompoundStatement(fork1line3, fork1line4)));

        IStatement line9 = new ForkStatement(fork1);
        IStatement line10 = new AwaitLatchStatement("cnt");
        IStatement line11 = new PrintStatement(new ValueExpression(new IntValue(100)));
        IStatement line12 = new CountdownLatchStatement("cnt");
        IStatement line13 = new PrintStatement(new ValueExpression(new IntValue(100)));

        IStatement exTest2 = new CompoundStatement(line1,
                new CompoundStatement(line2,
                        new CompoundStatement(line3,
                                new CompoundStatement(line4,
                                        new CompoundStatement(line5,
                                                new CompoundStatement(line6,
                                                        new CompoundStatement(line7,
                                                                new CompoundStatement(line8,
                                                                        new CompoundStatement(line9,
                                                                                new CompoundStatement(line10,
                                                                                        new CompoundStatement(line11,
                                                                                                new CompoundStatement(line12, line13))))))))))));
        return exTest2;
    }

    public static IStatement multiCompoundStatementTestProgramStatement() {
        IStatement line1 = new VariableDeclarationStatement("v", new IntType());
        IStatement line2 = new VariableDeclarationStatement("a", new ReferenceType(new IntType()));
        IStatement line3 = new AssignStatement("v", new ValueExpression(new IntValue(10)));
        IStatement line4 = new HeapAllocationStatement("a", new ValueExpression(new IntValue(22)));

        IStatement forkline1 = new HeapWritingStatement("a", new ValueExpression(new IntValue(30)));
        IStatement forkline2 = new AssignStatement("v", new ValueExpression(new IntValue(32)));
        IStatement forkline3 = new PrintStatement(new VariableLookupExpression("v"));
        IStatement forkline4 = new PrintStatement(new HeapReadingExpression(new VariableLookupExpression("a")));
        IStatement line5 = new ForkStatement(new CompoundStatement(forkline1,
                new CompoundStatement(forkline2,
                        new CompoundStatement(forkline3, forkline4))));

        IStatement line6 = new PrintStatement(new VariableLookupExpression("v"));
        IStatement line7 = new PrintStatement(new HeapReadingExpression(new VariableLookupExpression("a")));

        IStatement ex21 = new MultiCompoundStatement(line1, line2, line3, line4, line5, line6, line7);
        return ex21;
    }

}
