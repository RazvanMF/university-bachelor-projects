package model.statements;

import model.ProgramState;
import utils.ExeStack;

public class CompoundStatement implements IStatement {
    IStatement firstSt, secondSt;
    public ProgramState execute(ProgramState state) {
        ExeStack<IStatement> stack = state.getExeStack();
        stack.push(secondSt);
        stack.push(firstSt);
        return state;
    }

    @Override
    public String toString() {
        return "(" + firstSt.toString() + "; " + secondSt.toString() + ")";
    }
}
