package storage;
import model.GeometricForm;

public interface IRepository {
    boolean add(GeometricForm form);
    boolean remove(GeometricForm form);
    GeometricForm[] getAll();

}
