/*
* 7. Se da o colectie de mai multe obiecte avind forme de cuburi, sfere si cilindrii.
*    Sa se afiseze obiectele avind volumul mai mare decit 25cm3.
*
* */

import controller.Controller;
import storage.MemRepository;
import model.*;
import view.UI;

public class Main {
    public static void main(String[] args) {
        MemRepository repo = new MemRepository();

        GeometricForm form1 = new Cube(7);
        GeometricForm form2 = new Cylinder(5, 10);
        GeometricForm form3 = new Sphere(10);
        GeometricForm form4 = new Cube(2);
        GeometricForm form5 = new Cylinder(1, 3);
        GeometricForm form6 = new Sphere(1);

        repo.add(form1);
        repo.add(form2);
        repo.add(form3);
        repo.add(form4);
        repo.add(form5);
        repo.add(form6);

        Controller cont = new Controller(repo);
        UI ui = new UI(cont);

        ui.runLoop();

    }

    void repoTest() {
        MemRepository repo = new MemRepository();
        GeometricForm form1 = new Cube(7);
        GeometricForm form2 = new Cylinder(5, 10);
        GeometricForm form3 = new Sphere(10);
        GeometricForm form4 = new Cube(2);

        repo.add(form1);
        repo.add(form2);
        repo.add(form3);
        repo.add(form4);

        GeometricForm form5 = new Cube(7);

        GeometricForm[] reporef = repo.getAll();

        System.out.println("add check:");
        for (GeometricForm form : repo.getAll()) {
            if (form != null)
                System.out.println(form);
        }

        System.out.println("remove check");
        repo.remove(form5);

        reporef = repo.getAll();
        for (int i = 0; i < repo.getSize(); i++) {
            System.out.println(reporef[i]);
        }
    }
}