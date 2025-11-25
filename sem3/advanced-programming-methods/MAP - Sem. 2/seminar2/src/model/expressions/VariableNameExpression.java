package model.expressions;

import model.types.IValue;
import utils.SymTable;

public class VariableNameExpression implements IExpression {
    // expression is equal to the value of the variable
    String id;

    @Override
    public IValue evaluation(SymTable<String, IValue> table) {
        return table.lookup(id);
    }
}
