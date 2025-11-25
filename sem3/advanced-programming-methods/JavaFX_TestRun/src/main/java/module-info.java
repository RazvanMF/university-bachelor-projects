module com.example.javafx_testrun {
    requires javafx.controls;
    requires javafx.fxml;

    requires org.controlsfx.controls;
    requires com.dlsc.formsfx;

    opens com.example.javafx_testrun to javafx.fxml;
    exports com.example.javafx_testrun;
}