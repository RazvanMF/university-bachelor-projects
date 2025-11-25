package model.statements;

import model.ProgramState;
import model.expressions.IExpression;
import model.types.IType;
import model.types.IValue;
import utils.ExeStack;
import utils.SymTable;

public class AssignStatement {
    String id;
    IExpression expression;

    public AssignStatement(String i, IExpression exp) {
        id = i;
        expression = exp;
    }

    @Override
    public String toString() {
        return id + "=" + expression.toString();
    }

    public ProgramState execute(ProgramState state) {
        ExeStack<IStatement> stack = state.getExeStack();
        SymTable<String, IValue> symTbl = state.getSymTable();
        return null;
    }
}
