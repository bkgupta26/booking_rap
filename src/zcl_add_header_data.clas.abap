CLASS zcl_add_header_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_add_header_data IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA: lt_header TYPE TABLE OF zsales_header_bk.

    lt_header = VALUE #(
                  ( order_id = '001' order_date = '20260325' buyer_name = 'TechSolutions Inc.' gross_amt = '1500.00' currency_cd = 'USD'  )
                  ( order_id = '002' order_date = '20260328' buyer_name = 'Global Retailers Ltd' gross_amt = '850.50' currency_cd = 'EUR'  )
                  ( order_id = '003' order_date = '20260401' buyer_name = 'Bharat Software Hub' gross_amt = '12500.00' currency_cd = 'INR'  )
                  ( order_id = '004' order_date = '20260402' buyer_name = 'Precision Systems' gross_amt = '420.00' currency_cd = 'GBP'  )
                  ( order_id = '005' order_date = '20260403' buyer_name = 'Apex Logistics' gross_amt = '2750.75' currency_cd = 'AUD'  )
                ).

    INSERT zsales_header_bk FROM TABLE @lt_header.

    IF sy-subrc = 0.
      out->write( |Success! { sy-dbcnt } records were inserted.| ).
    ELSEIF sy-dbcnt > 0.
      out->write( |Partial Success: { sy-dbcnt } records inserted, some duplicates were skipped.| ).
    ELSE.
      out->write( 'Error: No records were inserted. They may already exist.' ).
    ENDIF.

  ENDMETHOD.
ENDCLASS.
