package com.example.toyinterpreterguiversion.model.statements;
import com.example.toyinterpreterguiversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion.model.ProgramState;
import com.example.toyinterpreterguiversion.model.expressions.IExpression;
import com.example.toyinterpreterguiversion.model.types.BoolType;
import com.example.toyinterpreterguiversion.model.types.IType;
import com.example.toyinterpreterguiversion.model.values.BoolValue;
import com.example.toyinterpreterguiversion.model.values.IValue;
import com.example.toyinterpreterguiversion.utils.DictionaryADT;
import com.example.toyinterpreterguiversion.utils.StackADT;

public class IfStatement implements IStatement{
    IStatement ifClause, elseClause;
    IExpression expr;

    public IfStatement(IExpression ex, IStatement ifc, IStatement elc) {
        expr = ex; ifClause = ifc; elseClause = elc;
    }

    @Override
    public String toString() {
        return String.format("IF %s THEN %s ELSE %s", expr.toString(), ifClause.toString(),
                elseClause.toString());
    }

    @Override
    public ProgramState execute(ProgramState state) throws StandardException {
        StackADT<IStatement> exeStack = state.getExeStack();
        DictionaryADT<String, IValue> symTable = state.getSymTable();

        IValue resultEval = expr.evaluate(symTable, state.getHeap());
        if (!(resultEval instanceof BoolValue))
            throw new StandardException(String.format("Given expression %s not a conditional expression",
                    expr.toString()));
        else {
            boolean valueEval = ((BoolValue) resultEval).getValue();
            if (valueEval)
                exeStack.push(ifClause);
            else
                exeStack.push(elseClause);
        }
        //return state;
        return null;
    }

    @Override
    public DictionaryADT<String, IType> typecheck(DictionaryADT<String, IType> typeEnv) throws StandardException {
        IType typexp = expr.typecheck(typeEnv);
        if (typexp.equals(new BoolType())) {
            ifClause.typecheck(typeEnv.deepcopy());
            elseClause.typecheck(typeEnv.deepcopy());
            return typeEnv;
        }
        else
            throw new StandardException("The condition of IF has not the type bool");
    }
}
