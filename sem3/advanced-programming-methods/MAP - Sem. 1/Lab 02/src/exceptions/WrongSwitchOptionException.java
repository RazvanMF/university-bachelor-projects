package exceptions;

public class WrongSwitchOptionException extends Exception{
    public WrongSwitchOptionException() {
    }

    public WrongSwitchOptionException(String message) {
        super(message);
    }

    public WrongSwitchOptionException(String message, Throwable cause) {
        super(message, cause);

    }
}
