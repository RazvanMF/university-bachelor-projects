#include <QtWidgets/QApplication>
#include <QtWidgets>

#include "Repository.h"
#include "Controller.h"
#include "DoctorView.h"
#include "ObserverSubject.h"

int main(int argc, char *argv[])
{
    QApplication a(argc, argv);
    DoctorRepository doc_repo{};
    PatientRepository pat_repo{};
    Controller controller{ &doc_repo, &pat_repo };
    Subject overseer{};

    QObject::connect(&a, &QApplication::aboutToQuit, QApplication::instance(), [&] {
        pat_repo.writeToFile();
        });

    std::vector<DoctorView*> addresses;
    for (Doctor doc : doc_repo.returnRepo()) {
        DoctorView* new_doctor = new DoctorView{ doc.getName(), doc.getSpecialization(), &controller, &overseer};
        addresses.push_back(new_doctor);
        overseer.registerObserver(new_doctor);
        new_doctor->show();
    }

    return a.exec();
}
