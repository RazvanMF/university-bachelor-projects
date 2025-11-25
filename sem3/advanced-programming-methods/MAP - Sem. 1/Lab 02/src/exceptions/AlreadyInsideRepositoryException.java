package exceptions;

public class AlreadyInsideRepositoryException extends Exception{
    public AlreadyInsideRepositoryException() {
    }

    public AlreadyInsideRepositoryException(String message) {
        super(message);
    }

    public AlreadyInsideRepositoryException(String message, Throwable cause) {
        super(message, cause);
    }
}
