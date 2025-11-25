package ro.ssvv_v1.repository;

import ro.ssvv_v1.domain.Student;
import ro.ssvv_v1.validation.*;

public class StudentRepository extends AbstractCRUDRepository<String, Student> {
    public StudentRepository(Validator<Student> validator) {
        super(validator);
    }
}

