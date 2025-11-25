package ro.ssvv_v1.validation;

public interface Validator<E> {
    void validate(E entity) throws ValidationException;
}