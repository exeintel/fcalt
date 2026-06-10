program fcalt
  implicit none
  real :: a, b, result
  integer :: choice, ios
  logical :: running

  running = .true.

  do while (running)
    call print_menu()
    read(*,*, iostat=ios) choice
    if (ios /= 0) then
      print *, "Invalid input."
      cycle
    end if

    if (choice < 1 .or. choice > 6) then
      print *, "Invalid choice. Enter a number between 1 and 6."
      cycle
    end if

    if (choice == 6) then
      running = .false.
      print *, "Goodbye!"
      exit
    end if

    print *, "Enter first number:"
    read(*,*, iostat=ios) a
    if (ios /= 0) then
      print *, "Invalid number."
      cycle
    end if

    print *, "Enter second number:"
    read(*,*, iostat=ios) b
    if (ios /= 0) then
      print *, "Invalid number."
      cycle
    end if

    select case (choice)
      case (1)
        result = a + b
        print 100, a, "+", b, result
      case (2)
        result = a - b
        print 100, a, "-", b, result
      case (3)
        result = a * b
        print 100, a, "*", b, result
      case (4)
        if (abs(b) < tiny(0.0)) then
          print *, "Error: Division by zero."
        else
          result = a / b
          print 100, a, "/", b, result
        end if
      case (5)
        result = a ** b
        print 100, a, "^", b, result
      case default
        print *, "Unknown operation."
    end select
  end do

100 format(F10.3, 1X, A, 1X, F10.3, " = ", F10.3)

contains

  subroutine print_menu()
    print *, ""
    print *, "====== FCALT ======"
    print *, "1. Add (+)"
    print *, "2. Subtract (-)"
    print *, "3. Multiply (*)"
    print *, "4. Divide (/)"
    print *, "5. Power (^)"
    print *, "6. Exit"
    print *, "==================="
    print *, "Enter your choice (1-6):"
  end subroutine print_menu

end program fcalt
