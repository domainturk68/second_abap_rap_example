CLASS lhc_Student DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR Student RESULT result.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR Student RESULT result.

    METHODS create FOR MODIFY
      IMPORTING entities FOR CREATE Student.

    METHODS earlynumbering_create FOR NUMBERING
      IMPORTING entities FOR CREATE Student.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE Student.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE Student.

    METHODS read FOR READ
      IMPORTING keys FOR READ Student RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK Student.

    METHODS rba_Academic FOR READ
      IMPORTING keys_rba FOR READ Student\_Academic FULL result_requested RESULT result LINK association_links.

    METHODS cba_Academic FOR MODIFY
      IMPORTING entities_cba FOR CREATE Student\_Academic.

    METHODS earlynumbering_cba_Academic FOR NUMBERING
      IMPORTING entities FOR CREATE Student\_Academic.

ENDCLASS.

CLASS lhc_Student IMPLEMENTATION.

  METHOD get_instance_features.
  ENDMETHOD.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD create.

    zmza_cl_api_student=>get_instance( )->create_student(
      EXPORTING
        entities = entities
      CHANGING
        mapped   = mapped
        failed   = failed
        reported = reported
    ).

  ENDMETHOD.

  METHOD earlynumbering_create.

    zmza_cl_api_student=>get_instance( )->earlynumbering_create_student(
      EXPORTING
        entities = entities
      CHANGING
        mapped   = mapped
        failed   = failed
        reported = reported
    ).

  ENDMETHOD.

  METHOD update.

    zmza_cl_api_student=>get_instance( )->update_student(
      EXPORTING
        entities = entities
      CHANGING
        mapped   = mapped
        failed   = failed
        reported = reported
    ).

  ENDMETHOD.

  METHOD delete.
  ENDMETHOD.

  METHOD read.

    zmza_cl_api_student=>get_instance( )->read_student(
      EXPORTING
        keys    = keys
      CHANGING
        result  = result
        failed  = failed
        reported = reported
    ).

  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD rba_Academic.
  ENDMETHOD.

  METHOD cba_Academic.

    zmza_cl_api_student=>get_instance( )->cba_academic(
        EXPORTING
            entities_cba = entities_cba
        CHANGING
            mapped = mapped
            failed = failed
            reported = reported
      ).

  ENDMETHOD.

  METHOD earlynumbering_cba_Academic.

    zmza_cl_api_student=>get_instance( )->earlynumbering_cba_academic(
      EXPORTING
        entities = entities
      CHANGING
        mapped   = mapped
        failed   = failed
        reported = reported
    ).

  ENDMETHOD.

ENDCLASS.

CLASS lhc_academic DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE academic.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE academic.

    METHODS read FOR READ
      IMPORTING keys FOR READ academic RESULT result.

    METHODS rba_Student FOR READ
      IMPORTING keys_rba FOR READ academic\_Student FULL result_requested RESULT result LINK association_links.

ENDCLASS.

CLASS lhc_academic IMPLEMENTATION.

  METHOD update.
  ENDMETHOD.

  METHOD delete.
  ENDMETHOD.

  METHOD read.
  ENDMETHOD.

  METHOD rba_Student.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZMZA_I_STUDENT DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZMZA_I_STUDENT IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.

    zmza_cl_api_student=>get_instance( )->savedata(
      CHANGING
        reported = reported
    ).

  ENDMETHOD.

  METHOD cleanup.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
