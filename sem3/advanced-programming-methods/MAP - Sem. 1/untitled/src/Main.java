/*
List<Integer> numbers = Arrays.asList(1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14,15);
Using Java functional style (Java streams), please write a Java stream program that is doing
the following operations in the following order:
a)eliminates all the numbers which neither are multiple of 3 nor of 4;
b)transform each remaining number into its succesor modulo 3;
c)compute the sum modulo 2 of the remaining numbers
* */


import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

public class Main {
    public static void main(String[] args) {
        List<Integer> numbers = Arrays.asList(1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 15);
        var result = numbers.stream()
                .filter(num -> num % 3 == 0 || num % 4 == 0)
                .mapToInt(num -> ((num + 1) % 3))
                .sum() % 2;
    }
}