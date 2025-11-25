package storage;
import model.GeometricForm;

public class MemRepository implements IRepository {
    GeometricForm[] localmem;
    int index;

    public MemRepository() {
        localmem = new GeometricForm[500];
        index = 0;
    }

    public boolean add(GeometricForm form) {
        for (int i = 0; i < index; i += 1) {
            if (localmem[i].equals(form))
                return false;
        }
        localmem[index++] = form;
        return true;
    }

    public boolean remove(GeometricForm form) {
        boolean removalFlag = false;
        for (int i = 0; i < index; i += 1) {
            if (localmem[i].equals(form)) {
                removalFlag = true;
                for (int j = i; j < index - 1; j += 1) {
                    localmem[j] = localmem[j + 1]; //shift to the end
                }
                localmem[index - 1] = null;
                index -= 1;
            }
        }
        return removalFlag;
    }

    public GeometricForm[] getAll() {
        return localmem.clone();
    }

    public int getSize() {
        return index;
    }
}
