CLASS zmza_cl_api_student DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    TYPES: tt_create_student TYPE TABLE FOR CREATE zmza_i_student\\Student,
           tt_mapped_early   TYPE RESPONSE FOR MAPPED EARLY zmza_i_student,
           tt_response_early TYPE RESPONSE FOR FAILED EARLY zmza_i_student,
           tt_reported_early TYPE RESPONSE FOR REPORTED EARLY zmza_i_student,
           tt_reported_late  TYPE RESPONSE FOR REPORTED LATE zmza_i_student.

    TYPES: tt_student_keys   TYPE TABLE FOR READ IMPORT zmza_i_student\\Student,
           tt_student_result TYPE TABLE FOR READ RESULT zmza_i_student\\Student,
           tt_student_update TYPE TABLE FOR UPDATE zmza_i_student\\Student.

    TYPES: tt_cba_academic TYPE TABLE FOR CREATE zmza_i_student\\student\_academic.

    TYPES: tt_student_delete TYPE TABLE FOR DELETE zmza_i_student\\Student.


    " Create Constructor
    CLASS-METHODS: get_instance
      RETURNING VALUE(ro_instance) TYPE REF TO zmza_cl_api_student
      RAISING   cx_root.

    " Class Methods
    METHODS:
      " early number method
      earlynumbering_create_student
        IMPORTING entities TYPE tt_create_student
        CHANGING  mapped   TYPE tt_mapped_early
                  failed   TYPE tt_response_early
                  reported TYPE tt_reported_early,

      "create method
      create_student
        IMPORTING entities TYPE tt_create_student
        CHANGING  mapped   TYPE tt_mapped_early
                  failed   TYPE tt_response_early
                  reported TYPE tt_reported_early,

      "save method
      savedata
        CHANGING reported TYPE tt_reported_late,

      get_next_id
        RETURNING VALUE(rv_id) TYPE string,

      get_next_student_id
        RETURNING VALUE(rv_studentid) TYPE i,

      "read method
      read_student
        IMPORTING keys     TYPE tt_student_keys
        CHANGING  result   TYPE tt_student_result
                  failed   TYPE tt_response_early
                  reported TYPE tt_reported_early,

      "update method
      update_student
        IMPORTING entities TYPE tt_student_update
        CHANGING  mapped   TYPE tt_mapped_early
                  failed   TYPE tt_response_early
                  reported TYPE tt_reported_early,

      "early numbering create academic
      earlynumbering_cba_academic
        IMPORTING entities TYPE tt_cba_academic
        CHANGING  mapped   TYPE tt_mapped_early
                  failed   TYPE tt_response_early
                  reported TYPE tt_reported_early,

      cba_academic
        IMPORTING entities_cba TYPE tt_cba_academic
        CHANGING  mapped       TYPE tt_mapped_early
                  failed       TYPE tt_response_early
                  reported     TYPE tt_reported_early,

      "delete method
      delete_student
        IMPORTING keys     TYPE tt_student_delete
        CHANGING  mapped   TYPE tt_mapped_early
                  failed   TYPE tt_response_early
                  reported TYPE tt_reported_early.

  PROTECTED SECTION.

  PRIVATE SECTION.

    CLASS-DATA: mo_instance TYPE REF TO zmza_cl_api_student,
                gt_student  TYPE STANDARD TABLE OF zmza_tb_student,
                gs_mapped   TYPE tt_mapped_early,
                gt_result   TYPE STANDARD TABLE OF zmza_tb_academic.

    DATA gr_student_d TYPE RANGE OF zmza_tb_student-id.

ENDCLASS.



CLASS zmza_cl_api_student IMPLEMENTATION.
  METHOD get_instance.
    mo_instance = COND #( WHEN mo_instance IS BOUND THEN mo_instance ELSE NEW #( ) ).
    ro_instance = mo_instance.
  ENDMETHOD.

  METHOD get_next_id.
    TRY.
        rv_id = cl_uuid_factory=>create_system_uuid( )->create_uuid_x16( ).
      CATCH cx_uuid_error.
    ENDTRY.
  ENDMETHOD.

  METHOD get_next_student_id.
    SELECT MAX( studentid ) INTO @DATA(lv_max_id) FROM zmza_tb_student.
    rv_studentid = lv_max_id + 1.
  ENDMETHOD.

  METHOD earlynumbering_create_student.
    DATA(ls_mapped) = gs_mapped.
    DATA(lv_new_id) = get_next_id(  ).

    "buffer table update
    READ TABLE gt_student ASSIGNING FIELD-SYMBOL(<lfs_student>) INDEX 1.
    IF <lfs_student> IS ASSIGNED.
      <lfs_student>-id = lv_new_id.
      UNASSIGN <lfs_student>.
    ENDIF.

    mapped-student = VALUE #(
    FOR ls_entities IN entities WHERE ( id IS INITIAL )
     (
        %cid = ls_entities-%cid
        %is_draft = ls_entities-%is_draft
        id   = lv_new_id )
     ).
  ENDMETHOD.

  METHOD create_student.
    gt_student = CORRESPONDING #( entities MAPPING FROM ENTITY ).
    "new syntax
    IF NOT gt_student[] IS INITIAL.
      gt_student[ 1 ]-studentid = get_next_student_id(  ).
    ENDIF.

    mapped = VALUE #(
        student = VALUE #(
            FOR ls_entity IN entities (
            %cid = ls_entity-%cid
            %key = ls_entity-%key
            %is_draft = ls_entity-%is_draft
            )
        )
     ).
  ENDMETHOD.

  METHOD savedata.
    IF NOT gt_student[] IS INITIAL.
      MODIFY zmza_tb_student FROM TABLE @gt_student.
    ENDIF.
  ENDMETHOD.

  METHOD read_student.
    SELECT * FROM zmza_tb_student
      INTO TABLE @DATA(lt_student_data)
      FOR ALL ENTRIES IN @keys
      WHERE id = @keys-id.

    result = CORRESPONDING #( lt_student_data ).
  ENDMETHOD.

  METHOD update_student.
    DATA: lt_student_update   TYPE STANDARD TABLE OF zmza_tb_student,
          lt_student_update_x TYPE STANDARD TABLE OF zmza_tb_student.

    lt_student_update = CORRESPONDING #( entities MAPPING FROM ENTITY ).
    lt_student_update_x = CORRESPONDING #( entities MAPPING FROM ENTITY USING CONTROL ).

    IF NOT lt_student_update IS INITIAL.
      SELECT * FROM zmza_tb_student
      FOR ALL ENTRIES IN @lt_student_update
      WHERE id = @lt_student_update-id
      INTO TABLE @DATA(lt_student_update_old).
    ENDIF.

    gt_student = VALUE #(
        FOR x = 1 WHILE x <= lines( lt_student_update )
        LET
        ls_control_flag = VALUE #( lt_student_update_x[ x ] OPTIONAL )
        ls_student_new  = VALUE #( lt_student_update[ x ] OPTIONAL )
        ls_student_old  = VALUE #( lt_student_update_old[ id = ls_student_new-id ] OPTIONAL )
        IN
        (
            id = ls_student_new-id
            studentid = COND #( WHEN ls_control_flag-studentid IS NOT INITIAL
                                THEN ls_student_new-studentid ELSE ls_student_old-studentid )
            firstname = COND #( WHEN ls_control_flag-firstname IS NOT INITIAL
                                THEN ls_student_new-firstname ELSE ls_student_old-firstname )
            lastname  = COND #( WHEN ls_control_flag-lastname IS NOT INITIAL
                                THEN ls_student_new-lastname ELSE ls_student_old-lastname )
            age = COND #( WHEN ls_control_flag-age IS NOT INITIAL
                                THEN ls_student_new-age ELSE ls_student_old-age )
            course = COND #( WHEN ls_control_flag-course IS NOT INITIAL
                                THEN ls_student_new-course ELSE ls_student_old-course )
            courseduration = COND #( WHEN ls_control_flag-courseduration IS NOT INITIAL
                                THEN ls_student_new-courseduration ELSE ls_student_old-courseduration )
            status = COND #( WHEN ls_control_flag-status IS NOT INITIAL
                                THEN ls_student_new-status ELSE ls_student_old-status )
            gender = COND #( WHEN ls_control_flag-gender IS NOT INITIAL
                                THEN ls_student_new-gender ELSE ls_student_old-gender )
            dob = COND #( WHEN ls_control_flag-dob IS NOT INITIAL
                                THEN ls_student_new-dob ELSE ls_student_old-dob )
        )
     ).

  ENDMETHOD.

  METHOD earlynumbering_cba_academic.
    DATA(lv_new_result_id) = get_next_id(  ).

    LOOP AT entities ASSIGNING FIELD-SYMBOL(<lfs_entities>).
      LOOP AT <lfs_entities>-%target ASSIGNING FIELD-SYMBOL(<lfs_entities_create>).
        mapped-academic = VALUE #(
            (
                %cid = <lfs_entities_create>-%cid
                %key = <lfs_entities_create>-%key
                %is_draft = <lfs_entities_create>-%is_draft
            ) ).
      ENDLOOP.
    ENDLOOP.

  ENDMETHOD.

  METHOD cba_academic.
    gt_result = VALUE #(
        FOR ls_entities_cba IN entities_cba
            FOR ls_result_cba IN ls_entities_cba-%target
            LET
                ls_rap_result = CORRESPONDING zmza_tb_academic( ls_result_cba MAPPING FROM ENTITY )
                IN ( ls_rap_result )
    ).
    mapped-academic = VALUE #(
        FOR i = 1 WHILE i <= lines( entities_cba )
        LET
            lt_results = VALUE #( entities_cba[ i ]-%target OPTIONAL )
            IN
            FOR j = 1 WHILE j <= lines( lt_results )
            LET
               ls_curr_result = VALUE #( lt_results[ j ] OPTIONAL )
               IN
               (
                %cid = ls_curr_result-%cid
                %key = ls_curr_result-%key
                id = ls_curr_result-Id
               )
        ).
  ENDMETHOD.

  METHOD delete_student.

    DATA: lt_student TYPE STANDARD TABLE OF zmza_tb_student.
    lt_student = CORRESPONDING #( keys MAPPING FROM ENTITY ).
    gr_student_d = VALUE #(
        FOR ls_student_d IN lt_student
        sign = 'I'
        option = 'EQ'
        ( low = ls_student_d-id )
    ).

  ENDMETHOD.

ENDCLASS.
