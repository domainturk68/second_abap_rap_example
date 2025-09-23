@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'interface entity for academic'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity zmza_i_academic as select from zmza_tb_academic
association to parent zmza_i_student as _student on $projection.Id = _student.ID
association[1..1] to ZMZA_I_course as _course on $projection.Course = _course.Value
association[1..1] to ZMZA_I_semester as _semester on $projection.Sem = _semester.Value
association[1..1] to ZMZA_I_Result as _result on $projection.Semresult = _result.Value
{
    key id as Id,
    key course as Course,
    key sem as Sem,
    _course.Description as CourseDesc,
    _semester.Description as SemDesc,
    semresult as Semresult,
    _result.Description as ResultDesc,
    _student
    
}
