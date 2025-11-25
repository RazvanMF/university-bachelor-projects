package controller;
import storage.IRepository;
import model.*;

import java.util.ArrayList;

public class Controller {
    IRepository repo;

    public Controller(IRepository repoReference) {
        this.repo = repoReference;
    }

    public boolean addToRepo(String shape, double hei, double rad) {
        return switch (shape) {
            case "Cube" -> {
                Cube lol = new Cube(hei);
                yield repo.add(lol);
            }
            case "Sphere" -> {
                Sphere lmao = new Sphere(rad);
                yield repo.add(lmao);
            }
            case "Cylinder" -> {
                Cylinder rofl = new Cylinder(rad, hei);
                yield repo.add(rofl);
            }
            default -> false;
        };
    }

    public boolean removeFromRepo(String shape, double hei, double rad) {
        return switch (shape) {
            case "Cube" -> {
                Cube lol = new Cube(hei);
                yield repo.remove(lol);
            }
            case "Sphere" -> {
                Sphere lmao = new Sphere(rad);
                yield repo.remove(lmao);
            }
            case "Cylinder" -> {
                Cylinder rofl = new Cylinder(rad, hei);
                yield repo.remove(rofl);
            }
            default -> false;
        };
    }

    public ArrayList<GeometricForm> filterBasedByVolume(double volume) {
        ArrayList<GeometricForm> list = new ArrayList<GeometricForm>();
        for (GeometricForm form : repo.getAll()) {
            if (form != null)
                if (form.getVolume() >= volume) {
                    list.add(form);
                }
        }
        return list;
    }

    public GeometricForm[] getAllFromRepo() {
        return repo.getAll();
    }
}
