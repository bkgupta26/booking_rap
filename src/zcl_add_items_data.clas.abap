CLASS zcl_add_items_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_add_items_data IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA lt_items TYPE TABLE OF zsales_item_bk.

    SELECT * FROM zsales_header_bk INTO TABLE @DATA(lt_header).

    LOOP AT lt_header INTO DATA(ls_header).
      DATA: lv_ord_desc TYPE z_de_order_desc.
      lv_ord_desc = |Order{ ls_header-order_id }|.

      lt_items = VALUE #(
        " Items for Order 001
        ( order_id = ls_header-order_id order_no = '100' order_desc = lv_ord_desc )
        ( order_id = ls_header-order_id order_no = '200' order_desc = lv_ord_desc )
        ( order_id = ls_header-order_id order_no = '300' order_desc = lv_ord_desc )
        ( order_id = ls_header-order_id order_no = '400' order_desc = lv_ord_desc )
      ).

      INSERT zsales_item_bk FROM TABLE @lt_items ACCEPTING DUPLICATE KEYS.
      CLEAR lt_items.
    ENDLOOP.

    SELECT * FROM zsales_item_bk INTO TABLE @DATA(lt_result).
    out->write(
    EXPORTING
    data = lt_result
    name = |Inserted record count: { lines( lt_result ) }| ).

  ENDMETHOD.
ENDCLASS.
