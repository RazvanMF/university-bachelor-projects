package storage;

import model.ProgramState;

public interface IRepository {
    ProgramState getCurrentProgram();
}
