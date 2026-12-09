#include <stdio.h>

void big2() {
    int num1, num2;

    // Ask the user to enter two numbers
    printf("Enter two integers: ");
    scanf("%d %d", &num1, &num2);

    // Compare the two numbers
    if (num1 > num2) {
        printf("%d is the biggest number.\n", num1);
    } else if (num2 > num1) {
        printf("%d is the biggest number.\n", num2);
    } else {
        printf("Both numbers are equal.\n");
    }

}

