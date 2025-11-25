package com.example.toyinterpreterguiversion.storage;

import com.example.toyinterpreterguiversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion.model.ProgramState;

import java.io.IOException;
import java.util.List;

public interface IRepository {
    //ProgramState getCurrentProgram();
    void logPrgStateExec(ProgramState program) throws StandardException, IOException;
    void signalStartState() throws IOException;
    void signalStopState() throws IOException;
    List<ProgramState> getProgramList();
    void setProgramList(List<ProgramState> progList);
}
