! nng_util.f90
!
! Author:  Philipp Engel
! Licence: ISC
module nng_util
    !! Utility routines.
    implicit none (type, external)
    private

    public :: c_f_str_ptr
    public :: f_c_str
contains
    subroutine c_f_str_ptr(c, f)
        !! Copies a C string, passed as a C pointer, to a Fortran string.
        use, intrinsic :: iso_c_binding, only: c_char, c_ptr, c_size_t, c_associated, c_f_pointer

        type(c_ptr),               intent(in)  :: c !! C string pointer.
        character(:), allocatable, intent(out) :: f !! Fortran string.

        integer           :: stat
        integer(c_size_t) :: n

        interface
            function c_strlen(str) bind(c, name='strlen')
                import :: c_ptr, c_size_t
                implicit none
                type(c_ptr), intent(in), value :: str
                integer(c_size_t)              :: c_strlen
            end function c_strlen
        end interface

        copy_block: block
            if (.not. c_associated(c)) exit copy_block
            n = int(c_strlen(c), c_size_t)
            if (n < 0) exit copy_block

            block
                character(n), pointer :: ptr
                call c_f_pointer(c, ptr)
                allocate (character(n) :: f, stat=stat)
                if (stat /= 0) exit copy_block
                f = ptr
            end block

            return
        end block copy_block

        if (.not. allocated(f)) f = ''
    end subroutine c_f_str_ptr

    pure function f_c_str(f) result(c)
        !! Converts Fortran string to C string. In Fortran 2023, use
        !! `f_c_string()` instead.
        use, intrinsic :: iso_c_binding, only: c_null_char

        character(*), intent(in)   :: f !! Fortran string.
        character(len_trim(f) + 1) :: c !! Null-terminated C string.

        c = trim(f) // c_null_char
    end function f_c_str
end module nng_util
