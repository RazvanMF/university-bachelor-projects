import math
import random
import time

def gcdViaDivisions(a, b):
    # this is Euclid's algorithm, with divisions
    remainder = 0
    while (b != 0):
        remainder = a % b
        a = b
        b = remainder
    return a

def primeFactors(n):
    i = 2
    powers = dict()
    while i * i <= n:
        if n % i:
            i += 1
        else:
            power = 0
            while (n % i == 0):
                n //= i
                power += 1
            powers[i] = power
    if n > 1:
        powers[n] = 1

    
    return powers

def gcdViaPrimeFactorization(a, b):
    # take the prime factors for a and b, and their powers, then do the intersection and multiply the factors (powered)
    powersA = primeFactors(a)
    powersB = primeFactors(b)

    set1 = set(powersA.keys())
    set2 = set(powersB.keys())
    intersection_set = set1.intersection(set2)

    gcd = 1
    for key in intersection_set:
        gcd *= key ** min(powersA[key], powersB[key])
    return gcd
        

def gcdViaSubtractions(a, b):
    # this is Euclid's algorithm, with subtractions
    if (a == 0):
        return b
    if (b == 0):
        return a
    
    while (a != b):
        if (a > b) :
            a = a - b
        else:
            b = b - a
    return a

if __name__ == '__main__':
    # gcdViaDivisions(907412980784932759832980890328749823749872398479832748932740, 12983901832090)
    for i in range(25):
        a = 0
        b = 0
        if (i < 5):
            a = random.randint(0, 1000)
            b = random.randint(0, 1000)
        elif (i < 10):
            a = random.randint(0, 1000000)
            b = random.randint(0, 1000000)
        elif (i < 15):
            a = random.randint(0, 1000000000)
            b = random.randint(0, 1000000000)
        # from here, we're checking how badly would the subtraction method perform.
        elif (i < 20):
            a = random.randint(0, 1000000000)
            b = random.randint(0, 1000)
        elif (i < 25):
            a = random.randint(0, 1000000000000)
            b = random.randint(0, 1000)

        start = time.time()
        valueDivisions = gcdViaDivisions(a, b)
        end = time.time()
        print(f"TAKE {i + 1}, FOR {a} AND {b}, EUCLID DIVISION = {valueDivisions}, {(end - start):.20f} s")

        start = time.time()
        valueSubtractions = gcdViaSubtractions(a, b)
        end = time.time()
        print(f"TAKE {i + 1}, FOR {a} AND {b}, EUCLID SUBTRACTION = {valueDivisions}, {(end - start):.20f} s")

        start = time.time()
        valuePrimes = gcdViaPrimeFactorization(a, b)
        end = time.time()
        print(f"TAKE {i + 1}, FOR {a} AND {b}, PRIME FACTORIZATION = {valueDivisions}, {(end - start):.20f} s")

        print()
