package ro.ssvv_v1.repository;

import ro.ssvv_v1.domain.Tema;
import ro.ssvv_v1.validation.*;

public class TemaRepository extends AbstractCRUDRepository<String, Tema> {
    public TemaRepository(Validator<Tema> validator) {
        super(validator);
    }
}

