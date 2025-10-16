C     Fortran子程序计算向量点积
      SUBROUTINE DOT_PRODUCT_VEC(N, A, B, RESULT)
C
C     参数说明:
C     N      - 向量长度
C     A, B   - 输入向量
C     RESULT - 点积结果
C
      INTEGER N
      REAL A(N), B(N), RESULT
      INTEGER I
C
C     计算点积
      RESULT = 0.0
      DO 10 I = 1, N
         RESULT = RESULT + A(I) * B(I)
   10 CONTINUE
C
      RETURN
      END
C
C     示例程序演示如何使用子程序
      PROGRAM TEST_DOT_PRODUCT
      INTEGER N
      PARAMETER (N = 5)
      REAL A(N), B(N), RESULT
      INTEGER I
C
C     初始化向量
      DO 20 I = 1, N
         A(I) = I * 1.0
         B(I) = I * 2.0
   20 CONTINUE
C
C     调用子程序计算点积
      CALL DOT_PRODUCT_VEC(N, A, B, RESULT)
C
C     输出结果
      PRINT *, 'Vector A:'
      DO 30 I = 1, N
         PRINT *, A(I)
   30 CONTINUE
C
      PRINT *, 'Vector B:'
      DO 40 I = 1, N
         PRINT *, B(I)
   40 CONTINUE
C
      PRINT *, 'Dot Product Result: ', RESULT
C
      STOP
      END