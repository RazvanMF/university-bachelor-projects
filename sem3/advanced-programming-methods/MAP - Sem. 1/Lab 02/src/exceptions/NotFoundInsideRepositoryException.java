package exceptions;

public class NotFoundInsideRepositoryException extends Exception {
    public NotFoundInsideRepositoryException() {
    }

    public NotFoundInsideRepositoryException(String message) {
        super(message);
    }

    public NotFoundInsideRepositoryException(String message, Throwable cause) {
        super(message, cause);
    }
}
