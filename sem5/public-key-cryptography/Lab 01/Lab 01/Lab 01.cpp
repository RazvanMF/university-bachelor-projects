#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <math.h>

int gcdViaDivisions(int a, int b) {
    // Euclid's algorithm, with repeated divisions.
    int remainder;
    while (b != 0) {
        remainder = a % b;
        a = b;
        b = remainder;
    }
    return a;
}

int gcdViaSubtractions(int a, int b) {
    // Euclid's algorithm, with repeated subtractions.
    if (a == 0) {
        return b;
    }
    if (b == 0) {
        return a;
    }

    while (a != b) {
        if (a > b) a = a - b;
        else b = b - a;
    }
    return a;
}

int gcdViaPrimeFactorizations(int a, int b) {
    // The minimum prime factorization method.
    int* factorsOfA = (int*)malloc(100);
    int* powersOfA = (int*)malloc(100);
    int nrFactorsA = 0, nrFactorsB = 0;
    int* factorsOfB = (int*)malloc(100);
    int* powersOfB = (int*)malloc(100);

    int divisor = 2;
    while (a != 1) {
        int power = 0;
        while (a % divisor == 0) {
            a /= divisor;
            power++;
        }
        if (power > 0) {
            factorsOfA[nrFactorsA] = divisor;
            powersOfA[nrFactorsA++] = power;
        }
        divisor++;
    }

    divisor = 2;
    while (b != 1) {
        int power = 0;
        while (b % divisor == 0) {
            b /= divisor;
            power++;
        }
        if (power > 0) {
            factorsOfB[nrFactorsB] = divisor;
            powersOfB[nrFactorsB++] = power;
        }
        divisor++;
    }
}

int main()
{
    int a = 5, b = 0;
    printf("GCD via division for %d and %d: %d\n", a, b, gcdViaDivisions(a, b));
    printf("GCD via subtraction for %d and %d: %d\n", a, b, gcdViaSubtractions(a, b));
}
