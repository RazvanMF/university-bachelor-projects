package exceptions;

public class InputErrorException extends Exception {
    public InputErrorException() {
    }

    public InputErrorException(String message) {
        super(message);
    }

    public InputErrorException(String message, Throwable cause) {
        super(message, cause);

    }
}
