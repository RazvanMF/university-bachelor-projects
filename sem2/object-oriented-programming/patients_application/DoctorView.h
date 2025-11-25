#pragma once
#include <qwidget.h>
#include <QtWidgets>

#include <string>
#include "Controller.h"
#include "ObserverSubject.h"
class DoctorView :
    public QWidget, public Observer
{
    Q_OBJECT
private:
    std::string name, specialization;
    Controller* controller_ref;
    Subject* overseer;

    QVBoxLayout* layout;
    QTableWidget* patient_table;

    QCheckBox* only_own;
    QFormLayout* add_prompts;
    QLabel* pat_name, * diag_name, * spec_name, * doc_name, * adm_name;
    QLineEdit* pat_text, * diag_text, * spec_text, * doc_text, * adm_text;
    QPushButton* add_button;

public:
    DoctorView(std::string _name, std::string _specialization, Controller* ref, Subject* _overseer, QWidget* parent = 0) : QWidget{ parent } {
        name = _name;
        specialization = _specialization;
        controller_ref = ref;
        overseer = _overseer;
        initGUI();
    }
    void initGUI();
    void connecter();
    void refreshTable();
    void update() override;

};

