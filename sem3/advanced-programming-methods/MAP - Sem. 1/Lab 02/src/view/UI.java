package view;
import controller.Controller;
import exceptions.*;
import model.GeometricForm;
import storage.IRepository;

import java.awt.*;
import java.util.ArrayList;
import java.util.Objects;
import java.util.Scanner;

class InputData {
    public String shape;
    public double radius, height_edge;

    public InputData(String sh, double rad, double hei) {
        shape = sh; radius = rad; height_edge = hei;
    }
}

public class UI {
    Controller serv;
    public UI(Controller cont) {
        serv = cont;
    }

    void printMenu() {
        System.out.println("~~~~~~~~MENU~~~~~~~~");
        System.out.println("1. View all shapes.");
        System.out.println("2. Add a shape.");
        System.out.println("3. Remove a shape");
        System.out.println("4. Filter shapes.");
        System.out.println("0. Exit");
        System.out.println("~~~~~~~~~~~~~~~~~~~~\n");
    }

    void inputFunction() throws InputErrorException,
            AlreadyInsideRepositoryException,
            NotFoundInsideRepositoryException,
            WrongSwitchOptionException {
        
        System.out.print(">>>");
        Scanner in = new Scanner(System.in);
        int option = in.nextInt();
        switch(option) {
            case 1:
                for (GeometricForm form : serv.getAllFromRepo()) {
                    if (form != null)
                        System.out.println(form);
                }
                System.out.println();

                break;

            case 2:
                InputData readerAdd = inputParser(in);
                if (serv.addToRepo(readerAdd.shape, readerAdd.height_edge, readerAdd.radius) == true)
                    System.out.println(readerAdd.shape + " added successfully\n");
                else
                    throw new AlreadyInsideRepositoryException("This shape is already inside the repository");
                break;

            case 3:
                InputData readerRem = inputParser(in);
                if (serv.removeFromRepo(readerRem.shape, readerRem.height_edge, readerRem.radius) == true)
                    System.out.println(readerRem.shape + " removed successfully\n");
                else
                    throw new NotFoundInsideRepositoryException("No such shape was found inside the repository");
                break;
            case 4:
                System.out.print("Maximum volume (USE \",\" FOR RATIONAL NUMBERS): ");
                double volume = in.nextDouble();
                ArrayList<GeometricForm> list = serv.filterBasedByVolume(volume);
                System.out.println("Shapes that have a volume larger than " + volume + ": ");
                for (GeometricForm form : list) {
                    System.out.println(form + " (Volume: " + form.getVolume() + ")");
                }
                break;
            case 0:
                in.close();
                System.out.println("See you never.");
                System.exit(0);
            default:
                //in.close();
                throw new WrongSwitchOptionException("Wrong input option");
        }
        //in.close();
    }

    InputData inputParser(Scanner in) throws InputErrorException {
        try {
            System.out.print("Type of shape (Cube/Sphere/Cylinder): ");
            String shape = in.next();
            double rad = 0;
            double hei = 0;
            if (shape.equals("Cube")) {
                System.out.print("Length of edge (USE \",\" FOR RATIONAL NUMBERS): ");
                hei = in.nextDouble();
            } else if (shape.equals("Sphere")) {
                System.out.print("Length of radius (USE \",\" FOR RATIONAL NUMBERS): ");
                rad = in.nextDouble();
            } else if (shape.equals("Cylinder")) {
                System.out.print("Length of height (USE \",\" FOR RATIONAL NUMBERS): ");
                hei = in.nextDouble();
                System.out.print("Length of radius (USE \",\" FOR RATIONAL NUMBERS): ");
                rad = in.nextDouble();
            } else
                throw new InputErrorException("Wrong type of shape");

            return new InputData(shape, rad, hei);
        }
        catch (Exception e) {
            throw e;
        }

    }

    boolean ExceptionHandler(Exception e) {
        System.out.println("An exception of type " + e.getClass() + "\n(" + e.getMessage() + ")" + " has occurred.");
        System.out.print("Do you want to continue the application? The last operation will be undone.\n[Y/N]: ");
        Scanner expIn = new Scanner(System.in);
        char option = expIn.next().charAt(0);
        return Character.toLowerCase(option) == 'y';
    }

    public void runLoop() {
        while (true) {
            try {
                printMenu();
                inputFunction();
            }
            catch (Exception e) {
                if (!ExceptionHandler(e))
                    break;
            }

        }
    }

}
