package controller;

import model.statements.IStatement;
import model.ProgramState;
import storage.IRepository;
import utils.ExeStack;
import exceptions.StandardErrorException;


public class Controller {
    IRepository repo;
    public Controller(IRepository r) {
        repo = r;
    }
    public IRepository getRepo() {
        return repo;
    }

    public void setRepo(IRepository repo) {
        this.repo = repo;
    }

    public ProgramState oneStep(ProgramState state) throws StandardErrorException {
        ExeStack<IStatement> stk = state.getExeStack();
        if(stk.isEmpty()) throw new StandardErrorException("prgstate stack is empty");
        IStatement crtStmt = stk.pop();
        return crtStmt.execute(state); //needs implementation
    }

    public void allStep() throws StandardErrorException {
        ProgramState prg = repo.getCurrentProgram(); // repo is the controller field of type MyRepoInterface
        //here you can display the prg state
        System.out.println(prg);
        while (!prg.getExeStack().isEmpty()){
            oneStep(prg);
            System.out.println(prg);
//here you can display the prg state
        }}

}