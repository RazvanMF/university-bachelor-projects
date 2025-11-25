package com.example.toyinterpreterguiversion.model.statements;

import com.example.toyinterpreterguiversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion.model.ProgramState;
import com.example.toyinterpreterguiversion.model.expressions.IExpression;
import com.example.toyinterpreterguiversion.model.types.BoolType;
import com.example.toyinterpreterguiversion.model.types.IType;
import com.example.toyinterpreterguiversion.model.values.BoolValue;
import com.example.toyinterpreterguiversion.model.values.IValue;
import com.example.toyinterpreterguiversion.utils.DictionaryADT;
import com.example.toyinterpreterguiversion.utils.HeapADT;
import com.example.toyinterpreterguiversion.utils.StackADT;

import java.io.IOException;

public class WhileStatement implements IStatement {
    IExpression condition;
    IStatement statementToExecute;

    public WhileStatement(IExpression cond, IStatement stExec) {
        condition = cond;
        statementToExecute = stExec;
    }

    @Override
    public ProgramState execute(ProgramState state) throws StandardException, IOException {
        StackADT<IStatement> exeStack = state.getExeStack();
        DictionaryADT<String, IValue> symTable = state.getSymTable();
        HeapADT<IValue> heap = state.getHeap();
        IValue conditionResult = condition.evaluate(symTable, heap);

        if (conditionResult.getType() instanceof BoolType) {
            boolean executor = ((BoolValue) conditionResult).getValue();
            if (executor) {
                exeStack.push(new WhileStatement(condition, statementToExecute));
                exeStack.push(statementToExecute);
            }
            //return state;
            return null;
        }
        else throw new StandardException("Expression was not evaluated as a boolean");
    }

    @Override
    public DictionaryADT<String, IType> typecheck(DictionaryADT<String, IType> typeEnv) throws StandardException {
        IType typexp = condition.typecheck(typeEnv);
        if (typexp.equals(new BoolType())) {
            statementToExecute.typecheck(typeEnv.deepcopy());
            return typeEnv;
        }
        else
            throw new StandardException("The condition of WHILE does not have the type bool");
    }

    @Override
    public String toString() {
        return String.format("while (%s), do (%s)", condition.toString(), statementToExecute.toString());
    }
}
