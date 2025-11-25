package ro.ssvv_v1.validation;

public class ValidationException extends RuntimeException{
    public ValidationException(String exception) {
        super(exception);
    }
}

