CLASS zfirst_abap_class_bk DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zfirst_abap_class_bk IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
*    out->write(
*    EXPORTING
*       data = | First ABAP Program on BTP Cloud |
*       name = | BK |
*     ).

* Add 5 records for Student data and display it to the user.
    TYPES: BEGIN OF Student,
             stud_id(3)      TYPE n,
             stud_name(30)   TYPE c,
             stud_course(30) TYPE c,
           END OF Student.

*    DATA: lt_student TYPE TABLE OF Student.

*    DATA: lt_student TYPE TABLE OF zstr_student_bk.

    DATA: lt_student TYPE ztab_student_bk.

    lt_student = VALUE #(
                    ( stud_id = '101' stud_name = 'Stud101' stud_course = 'BTP ABAP' )
                    ( stud_id = '102' stud_name = 'Stud102' stud_course = 'BTP Fiori' )
                    ( stud_id = '103' stud_name = 'Stud103' stud_course = 'BTP CAP' )
                ).

    out->write( data = lt_student ).

  ENDMETHOD.
ENDCLASS.
