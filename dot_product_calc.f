C This file contains a Fortran program and subroutine to calculate the dot product of two vectors.
      PROGRAM MAIN
      INTEGER N
      PARAMETER (N=3)
      REAL A(N), B(N), RESULT
C Initialize example vectors A and B
      DATA A /1.0, 2.0, 3.0/
      DATA B /4.0, 5.0, 6.0/
C Call the DOTPROD subroutine to calculate the dot product
      CALL DOTPROD(A, B, N, RESULT)
C Print the result
      PRINT *, 'Dot product is: ', RESULT
      STOP
      END

      SUBROUTINE DOTPROD(A, B, N, RESULT)
      INTEGER N, I
      REAL A(N), B(N), RESULT
C Initialize the result to zero
      RESULT = 0.0
C Loop to calculate the sum of products
      DO 10 I = 1, N
         RESULT = RESULT + A(I) * B(I)
   10 CONTINUE
      RETURN
      END