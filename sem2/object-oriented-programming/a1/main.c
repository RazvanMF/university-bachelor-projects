//ASSIGNMENT 1 - EXERCISE 3

//#define _CRT_SECURE_NO_WARNINGS
#include <stdio.h>

void DisplayMenu();
void ReadVector(int* vecLength, int vector[]);
void ComputePascalLines(int numLines);
void GetContiguousSubseq(int vector[], int length, int* startpoint, int* endpoint);
int IsPrime(int n);

int main(int argc, char** argv) {
	int hasExited = 0;
	int option = 0;

	int vecLength = 0;
	int vectorNums[1000];

	while (hasExited == 0) {
		DisplayMenu();
		printf(">");
		int retval = scanf("%d", &option);

		if (option == 1) {
			int* adrVecLength = &vecLength;
			ReadVector(adrVecLength, vectorNums);
		}
		else if (option == 2) {
			int numLines = 0;
			printf("\nEnter the number of lines:");
			retval = scanf("%d", &numLines);
			ComputePascalLines(numLines);
		}
		else if (option == 3) {
			int startPoint = 0, endPoint = 0;
			int* stAdr = &startPoint, * endAdr = &endPoint;

			GetContiguousSubseq(vectorNums, vecLength, stAdr, endAdr);

			printf("%d, %d\n", startPoint, endPoint);
			for (int i = startPoint; i <= endPoint; i++) {
				printf("%d ", vectorNums[i]);
			}
		}
		else if (option == 4) {
			hasExited = 1;
		}
	}


	return 0;
}


void DisplayMenu() {
	/*
	DisplayMenu(): Will display all possible operations the user can perform.
	return: nothing
	*/
	printf("\n----------MENU----------\n");
	printf("1. Read a vector of numbers from the console.\n");
	printf("2. Print the Pascal triangle of dimension \"n\" of all combinations C(m,k) of m objects taken by k, k = 0, 1, ..., m, for line m, where m = 1, 2, ..., n.\n");
	printf("3. Given a vector of numbers, find the longest contiguous subsequence of prime numbers.\n");
	printf("4. Exit the program.\n");
}

void ReadVector(int* vecLength, int vector[]) {
	int localVecLen = 0;
	printf("\nEnter the number of elements:");
	int retval = scanf("%d", &localVecLen);
	*vecLength = localVecLen;

	printf(">");
	for (int i = 0; i < localVecLen; i++) {
		retval = scanf("%d", &vector[i]);
	}
}

void ComputePascalLines(int lines) {
	/*
	ComputePascalLines(int lines): Will display for any integer "lines" the Pascal Triangle up until that line.
	param_int - lines: the number of lines
	return: nothing
	*/
	int line1Pascal[1000], line2Pascal[1000];
	int len1 = 1, len2 = 2;

	if (lines <= 0) {
		return;
	}

	switch (lines) {
	case 1:
		printf("1\n");
		break;
	default:
		printf("1\n1 1\n");
		break;
	}

	line2Pascal[0] = 1; line2Pascal[1] = 2; line2Pascal[2] = 1;
	len2 = 3;
	for (int l = 3; l <= lines; l++) {
		for (int i = 0; i < len2; i++) {
			printf("%d ", line2Pascal[i]);
		}
		printf("\n");

		for (int i = 0; i < len2; i++) {
			line1Pascal[i] = line2Pascal[i];
		}
		len1 = len2;

		for (int i = 1; i < len2; i++) {
			line2Pascal[i] = line1Pascal[i - 1] + line1Pascal[i];
		}
		line2Pascal[len2] = 1;
		len2 += 1;
	}
}

int IsPrime(int n) {
	/*
	IsPrime(int n): Will return 0 if the integer "n" is not prime, or 1 if it is.
	param_int - n: The number we need to check if it's prime
	return: 0 - number is not prime, 1 - number is prime
	*/
	if (n < 2)
		return 0;
	if (n == 2)
		return 1;
	if (n % 2 == 0)
		return 0;

	for (int d = 3; d * d <= n; d += 2) {
		if (n % d == 0)
			return 0;
	}

	return 1;
}

void GetContiguousSubseq(int vector[], int length, int* startpoint, int* endpoint) {
	/*
	GetContiguousSubseq(int vector[], int length, int* startpoint, int* endpoint) - for any vector with a specified length, the function will return
		by address the starting point and the ending point of the longest continuous subsequence composed of prime numbers.

	param_int[] - vector[]: the sequence of numbers we need to work with
	param_int - length: the length of said sequence
	param_*int - *startpoint: the address for a variable that represents the starting point of the longest continuous subsequence of prime numbers
	param_*int - *endpoint: the address for a variable that represents the ending point of the longest continuous subsequence of prime numbers
	return: nothing
	*/
	int localStart = 0, localEnd = 0;

	for (int i = 0; i < length; i++) {
		if (IsPrime(vector[i])) {
			localStart = i;
			while (IsPrime(vector[i])) {
				localEnd = i;
				i += 1;
			}
			if (localEnd - localStart > *endpoint - *startpoint) {
				*endpoint = localEnd;
				*startpoint = localStart;
			}
		}
	}

	if (localEnd - localStart > *endpoint - *startpoint) {
		*endpoint = localEnd;
		*startpoint = localStart;
	}
}