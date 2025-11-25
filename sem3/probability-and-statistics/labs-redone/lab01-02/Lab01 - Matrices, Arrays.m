# LAB 01 - Matrices and Arrays

matA = [1 0 -2; 2 1 3; 0 1 0];  # a matrix can be instantiated like this
matB = [2 1 1
        1 0 -1
        1 1 0];  # or like this

# put ; to mute the line, so it does not show on the cli

matC = matA - matB
matD = matA * matB
matE = matA .* matB  # .* is element by element multiplication, . before operator makes them work element by element
