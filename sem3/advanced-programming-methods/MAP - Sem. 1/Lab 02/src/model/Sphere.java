package model;

public class Sphere implements GeometricForm {
    double radius;

    //<editor-fold desc="Constructors">
    public Sphere(double rad) {
        this.radius = rad;
    }
    public Sphere() {
        this(0);
    }
    //</editor-fold>
    @Override
    public double getVolume() {
        return (4 * Math.PI * Math.pow(radius, 3) / 3);
    }

    @Override
    public boolean equals(Object obj) {
        if (obj instanceof Sphere cast) {
            return radius == cast.radius;
        }
        return false;
    }

    @Override
    public String toString() {
        return "Sphere with radius " + radius;
    }
}
