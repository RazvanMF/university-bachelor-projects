package storage;

import model.ProgramState;

import java.util.ArrayList;
import java.util.List;

public class Repository implements IRepository {
    private List<ProgramState> programs;

    public Repository() {
        programs = new ArrayList<ProgramState>();
    }

    void add(ProgramState state) {
        programs.add(state);
    }

    public ProgramState getCurrentProgram() {
        return null;
    }
}
