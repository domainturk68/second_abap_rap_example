@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'projection view for academic'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity zmza_c_academic as projection on zmza_i_academic
{
    @EndUserText.label: 'StudentId'
    key Id,
    @EndUserText.label: 'Course'
    key Course,
    @EndUserText.label: 'Semester'
    key Sem,
    CourseDesc,
    SemDesc,
    Semresult,
    ResultDesc,
    /* Associations */
    _student: redirected to parent zmza_c_student
}
