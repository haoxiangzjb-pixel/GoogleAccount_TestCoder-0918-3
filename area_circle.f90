program area_circle
    implicit none
    real, parameter :: pi = 3.14159265359
    real :: radius
    real :: area

    write(*,*) 'Enter the radius of the circle:'
    read(*,*) radius

    area = pi * radius**2

    write(*,*) 'The area of the circle is:', area

end program area_circle