program area_of_circle
    implicit none
    real :: radius, area
    real, parameter :: pi = 3.141592653589793

    write(*,*) 'Enter the radius of the circle:'
    read(*,*) radius

    area = pi * radius**2

    write(*,*) 'The area of the circle with radius ', radius, ' is ', area

end program area_of_circle