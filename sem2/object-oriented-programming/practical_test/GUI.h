#pragma once
#include <qwidget.h>
#include <QtWidgets>
#include "BioBacTableModel.h"
#include "Controller.h"

class GUI :
    public QWidget
{
    Q_OBJECT
private:
    Biologist owner;
    std::string name;
    std::vector<std::string> bacteria_spec;
    Controller* cont_ref;

    QVBoxLayout* layout;
    QTableView* data_table;
    QSortFilterProxyModel* model;
    BioBacTableModel* true_model;

    QComboBox* combo;

    QFormLayout* add_prompt;
    QLabel* name_lb, * spec_lb, * size_lb, * disease_lb;
    QLineEdit* name_tx, * spec_tx, * size_tx, * disease_tx;
    QPushButton* add_button;

public:
    GUI(Biologist owner, std::string name, std::vector<std::string> bact, Controller* cref, QSortFilterProxyModel* mod, BioBacTableModel* true_mod) {
        this->owner = owner;
        this->name = name;
        this->bacteria_spec = bact;
        this->cont_ref = cref;
        this->model = mod;
        this->true_model = true_mod;

        initGUI();
    }

    void initGUI();
    void connecter();
};

