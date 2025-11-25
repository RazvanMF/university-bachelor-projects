package ro.ssvv_v1;

public class Main {
    public static void main(String[] args) {
        System.out.println("Hello and welcome!");

        for (int i = 1; i <= 5; i++) {
            System.out.println("i = " + i);
        }
    }
}

// BBT  - specification: I/O, pre/post conditions
//      - Equivalence Classes, then Test Cases on Equivalence Classes
//      - Boundary Value Analysis, then Test Cases on that
//      - JUnit (@Lab)

// 1. isPrime
// Specification: Input: X = (x1, x2, ..., xn) => X = n, precond(x) ::= n belongs to N
//                Output: Z = (z1, z2, ..., zn) -> Z = r, postcond(x, z) ::=
//                          [r belongs to {T, F} ^ {r = T ^ n is prime} ^ {r = F ^ and is not prime}] v errorMessage

// EC is Equivalence Classes

// EC condition: n belongs to N, so VALID EC: n belongs to [...], and INVALID EC: n < 0, n > maxint  ( => 3 ECs)
// EC condition: [r belongs to {T, F} ^ {r = T ^ n is prime} ^ {r = F ^ and is not prime}],
    // so, VALID EC: r = T, r = F  (=> 2 ECs)
// EC condition: errorMessage, so INVALID EC: errorMessage, n does not belong to N  (=> 1 EC)
// EC condition: n even, so VALID EC: n = 2 => r = T; n != 2 but still even => r = F  (=> 2 ECs)
// EC condition: n = 1, so VALID EC: n = 1 => r = F (=> 1 EC)
// EC condition: n = 0, so VALID EC: n = 0 => r = F (=> 1 EC)

// thus, EC #1 is n belongs to [...], EC #2 is n < 0, EC #3 is n > maxint, EC #4 is r = T, EC #5 is r = F
// EC #6 is n does not belong to [...], EC #7 is n = 2 => r = T, EC #8 is n != 2 but still even => r = F,
// EC #9 is n = 1 => r = F, EC #10 is n = 0 => r = F

// [...] is the set of all natural numbers

// ! create a table out of these, and number all ECs, valid and invalid.


// TC is Test Case
// TC #1, for EC #2, input is -1, we expect errorMessage,
// TC #2, for EC #3, input is maxint + 1, we expect errorMessage,
// TC #3, for EC #6, input is -1.5, we expect errorMessage,
// TC #4, for ECs #1, 5 and 8, input is 10, we expect F,
// TC #5, for EC #7, input is 2, we expect T
// TC #6, for EC #9, input is 1, we expect F
// TC #7, for EC #10, input is 0, we expect F
// TC #8, for EC #7, input is 13, we expect T


// BVA is Boundary Value Analysis
// BVA #1-6, for EC cond. n belongs to [...], then we have {n = 0, n = maxint, n = -1, n = 1, n = maxint - 1, n = maxint + 1}
// BVA #7-8, for EC cond. for r belongs to {T, F}, then we have {r = T, r = F}

// from all TCs and BVAs, you create yet another table
// #TC | EC | BVA

// this is more to see the overlap between TCs and BVAs