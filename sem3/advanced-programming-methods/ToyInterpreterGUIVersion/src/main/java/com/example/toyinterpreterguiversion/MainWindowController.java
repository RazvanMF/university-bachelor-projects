package com.example.toyinterpreterguiversion;

import com.example.toyinterpreterguiversion.exceptions.StandardException;
import com.example.toyinterpreterguiversion.model.statements.IStatement;
import com.example.toyinterpreterguiversion.view.commands.*;
import javafx.collections.FXCollections;
import javafx.collections.ObservableList;
import javafx.fxml.FXML;
import javafx.fxml.FXMLLoader;
import javafx.scene.Scene;
import javafx.scene.control.Label;
import javafx.scene.control.ListView;
import javafx.stage.Stage;

import java.io.IOException;
import java.util.ArrayList;

public class MainWindowController {
    @FXML
    public ListView<IStatement> programList = new ListView<IStatement>();
    @FXML
    private Label welcomeText;

    @FXML
    private void initialize() throws StandardException {
        ArrayList<IStatement> programs = new ArrayList<>();
        programs.add(Pr1Command.programStatement());
        programs.add(Pr2Command.programStatement());
        programs.add(Pr3Command.programStatement());
        programs.add(Pr4Command.programStatement());
        programs.add(Pr5Command.programStatement());
        programs.add(Pr6Command.programStatement());
        programs.add(Pr7Command.programStatement());
        programs.add(Pr8Command.programStatement());
        programs.add(Pr9Command.programStatement());
        ObservableList<IStatement> items = FXCollections.observableArrayList(programs);
        programList.setItems(items);
    }

    @FXML
    protected void onOpenButtonClick() throws IOException {
        FXMLLoader fxmlLoader = new FXMLLoader(MainWindow.class.getResource("side-window.fxml"));
        Scene sidescene = new Scene(fxmlLoader.load());
        Stage sidestage = new Stage();
        sidestage.setScene(sidescene);
        sidestage.setTitle("Toy Interpreter - Program Window");

        SideWindowController controller = fxmlLoader.getController();
        controller.programToRun = programList.getSelectionModel().getSelectedItem();
        controller.manualInitialize();
        sidestage.show();
    }
}