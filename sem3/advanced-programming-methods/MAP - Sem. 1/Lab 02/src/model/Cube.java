package model;

public class Cube implements GeometricForm {
    double edge;

    //<editor-fold desc="Constructors">
    public Cube(double edg) {
        this.edge = edg;
    }
    public Cube() {
        this(0);
    }
    //</editor-fold>

    @Override
    public double getVolume() {
        return Math.pow(edge, 3);
    }

    @Override
    public boolean equals(Object obj) {
        if (obj instanceof Cube cast) {
            return edge == cast.edge;
        }
        return false;
    }

    @Override
    public String toString() {
        return "Cube with side " + edge;
    }
}
