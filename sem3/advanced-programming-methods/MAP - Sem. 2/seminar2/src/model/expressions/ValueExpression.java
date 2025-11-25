package model.expressions;

import model.types.IValue;
import utils.SymTable;

public class ValueExpression implements IExpression {
    IValue e;

    public ValueExpression(IValue toAssign) {
        e = toAssign;
    }

    @Override
    public IValue evaluation(SymTable<String, IValue> table) {
        return e;
    }
}
