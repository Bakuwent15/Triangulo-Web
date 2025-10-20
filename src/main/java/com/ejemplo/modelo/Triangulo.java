package com.example.model;

public class Triangulo {
    private double Base;
    private double Altura;

    public Triangulo(double Base, double Altura) {
        this.Base = Base;
        this.Altura = Altura;
    }

    public double getBase() {
        return Base;
    }

    public double getAltura() {
        return Altura;
    }

    // Área: A = (b * h) / 2
    public double CalcularArea() {
        return (Base * Altura) / 2.0;
    }

    // Perímetro (equilátero): P = 3 * b
    public double CalcularPerimetro() {
        return 3.0 * Base;
    }
}
