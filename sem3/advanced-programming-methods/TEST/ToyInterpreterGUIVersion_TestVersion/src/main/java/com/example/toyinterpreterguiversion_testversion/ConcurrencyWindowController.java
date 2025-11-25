package com.example.toyinterpreterguiversion_testversion;

import com.example.toyinterpreterguiversion_testversion.controller.Controller;
import com.example.toyinterpreterguiversion_testversion.model.ProgramState;
import com.example.toyinterpreterguiversion_testversion.utils.latchtable.LatchTableValueClass;
import javafx.collections.FXCollections;
import javafx.collections.ObservableList;
import javafx.fxml.FXML;
import javafx.scene.control.TableColumn;
import javafx.scene.control.TableView;
import javafx.stage.Stage;
import javafx.util.Pair;

import java.util.List;
import java.util.Map;

public class ConcurrencyWindowController {
    private Controller refApplication;

    @FXML private TableView latchTableView = new TableView<>();
          private ObservableList<LatchTableValueClass> latchTableElements;
          private TableColumn<LatchTableValueClass, String> addrLatchTableColumn;
          private TableColumn<LatchTableValueClass, String> valueLatchTableColumn;


    @FXML public void initialize() {
        addrLatchTableColumn = new TableColumn<>("Address");
        valueLatchTableColumn = new TableColumn<>("Value");
        latchTableView.getColumns().addAll(addrLatchTableColumn, valueLatchTableColumn);

        addrLatchTableColumn.prefWidthProperty().bind(latchTableView.widthProperty().multiply(0.5));
        valueLatchTableColumn.prefWidthProperty().bind(latchTableView.widthProperty().multiply(0.5));

        addrLatchTableColumn.setResizable(false);
        valueLatchTableColumn.setResizable(false);
    }

    public void manualInitialize(Controller pTR) {
        refApplication = pTR;
    }

    private void setLatchTableView() {
        latchTableElements = FXCollections.observableArrayList();
        addrLatchTableColumn.setCellValueFactory(cellData -> cellData.getValue().getAddressProperty());
        valueLatchTableColumn.setCellValueFactory(cellData -> cellData.getValue().getValueProperty());
        Map<Integer, Integer> latchTable = ProgramState.getLatchTable().getDictionary();
        for (Map.Entry<Integer, Integer> entry : latchTable.entrySet()) {
            latchTableElements.add(new LatchTableValueClass(entry.getKey(), entry.getValue()));
        }
        latchTableView.setItems(latchTableElements);
        latchTableView.refresh();
    }

    public void refresh() {
        setLatchTableView();
    }

    public void forceClose() {
        Stage stage = (Stage) latchTableView.getScene().getWindow();
        stage.close();
    }

}
