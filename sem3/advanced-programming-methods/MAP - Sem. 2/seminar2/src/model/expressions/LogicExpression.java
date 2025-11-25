package model.expressions;

import model.types.*;
import utils.SymTable;

public class LogicExpression implements IExpression {
    IExpression expression1, expression2;
    int operation; //1 - and, 2 - or

    public LogicExpression(IExpression exp1, IExpression exp2, int op) {
        expression1 = exp1; expression2 = exp2; operation = op;
    }

    @Override
    public IValue evaluation(SymTable<String, IValue> table) {
        IValue v1, v2;
        v1 = expression1.evaluation(table);
        if (v1.getType().equals(new CustomBooleanType())) {
            v2 = expression2.evaluation(table);
            if (v2.getType().equals(new CustomBooleanType())) {
                CustomBooleanValue operand1 = (CustomBooleanValue)v1;
                CustomBooleanValue operand2 = (CustomBooleanValue)v2;

                boolean value1, value2;
                value1 = operand1.getValue();
                value2 = operand2.getValue();

                switch (operation) {
                    case 1:
                        return new CustomBooleanValue(value1 && value2);
                    case 2:
                        return new CustomBooleanValue(value1 || value2);
                }
            }
            else
                return null; //exception
        }
        else
            return null; //exception

        return null;
    }
}
