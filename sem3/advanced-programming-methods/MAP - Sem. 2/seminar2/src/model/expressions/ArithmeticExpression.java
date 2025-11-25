package model.expressions;

import model.types.CustomIntegerType;
import model.types.CustomIntegerValue;
import model.types.IValue;
import utils.SymTable;

public class ArithmeticExpression implements IExpression {
    IExpression expression1, expression2;
    int operation; //1 - plus; 2 - minus; 3 - star; 4 - divide

    public ArithmeticExpression(IExpression exp1, IExpression exp2, int op) {
        expression1 = exp1; expression2 = exp2; operation = op;
    }

    @Override
    public IValue evaluation(SymTable<String, IValue> table) {
        IValue v1, v2;
        v1 = expression1.evaluation(table);
        if (v1.getType().equals(new CustomIntegerType())) {
            v2 = expression2.evaluation(table);
            if (v2.getType().equals(new CustomIntegerType())) {
                CustomIntegerValue operand1 = (CustomIntegerValue)v1;
                CustomIntegerValue operand2 = (CustomIntegerValue)v2;

                int number1, number2;
                number1 = operand1.getValue();
                number2 = operand2.getValue();

                switch (operation) {
                    case 1:
                        return new CustomIntegerValue(number1 + number2);
                    case 2:
                        return new CustomIntegerValue(number1 - number2);
                    case 3:
                        return new CustomIntegerValue(number1 * number2);
                    case 4:
                        if (number2 == 0)
                            return null; //exception
                        return new CustomIntegerValue(number1 / number2);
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
