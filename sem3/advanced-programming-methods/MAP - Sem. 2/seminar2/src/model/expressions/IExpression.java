package model.expressions;

import model.types.IValue;
import utils.SymTable;

public interface IExpression {
    IValue evaluation(SymTable<String, IValue> tbl);
}
