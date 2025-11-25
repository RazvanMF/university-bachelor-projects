package model;

public class Cylinder implements GeometricForm{
    double radius, height;

    //<editor-fold desc="Constructors">
    public Cylinder(double rad, double hei) {
        this.radius = rad; this.height = hei;
    }

    public Cylinder() {
        this(0, 0);
    }
    //</editor-fold>

    @Override
    public double getVolume() {
        return Math.PI * Math.pow(radius, 2) * height;
    }

    @Override
    public boolean equals(Object obj) {
        if (obj instanceof Cylinder cast) {
            return radius == cast.radius && height == cast.height;
        }
        return false;
    }

    @Override
    public String toString() {
        return "Cylinder with radius " + radius + " and height " + height;
    }
}
