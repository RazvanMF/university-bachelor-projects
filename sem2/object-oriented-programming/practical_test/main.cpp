#include <QtWidgets/QApplication>
#include <QtWidgets>
#include "GUI.h"
#include "Controller.h"
#include "BioBacTableModel.h"

int main(int argc, char *argv[])
{
    QApplication a(argc, argv);

    BacteriaRepository bacteria_repo{};
    BiologistRepository biologist_repo{};
    Controller controller{ &biologist_repo, &bacteria_repo };
    BioBacTableModel model{ &bacteria_repo };

    std::vector<GUI*> addresses;
    for (Biologist bio : biologist_repo.getAllData()) {
        QSortFilterProxyModel* filter = new QSortFilterProxyModel{};
        filter->setSourceModel(&model);
        filter->setFilterRegularExpression(controller.regularizedBacteria(bio).c_str());
        filter->setFilterKeyColumn(1);
        filter->sort(0);

        GUI* loltest = new GUI{bio, bio.getName(), bio.getBacteria(), &controller, filter, &model};
        addresses.push_back(loltest);
        loltest->show();
    }
    return a.exec();

    
}
