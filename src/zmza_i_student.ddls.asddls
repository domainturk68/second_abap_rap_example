@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Root Entity for Student'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zmza_i_student
as select from zmza_tb_student
composition[0..*] of zmza_i_academic as _academic
association[1..*]to zmza_i_gender as _gender on $projection.Gender = _gender.Value
{
    key id              as ID,
        studentid       as StudentID,
        firstname       as Firstname,
        lastname        as Lastname,
        age             as Age, 
        course          as Course,
        courseduration  as Courseduration,
        status          as Status,
        gender          as Gender,
        _gender.Description as GenderDesc,
        dob             as Dob,
        lastchangedat   as Lastchangedat,
        locallastchangedat as Locallastchangedat,
        // _assocation
        _academic,
        _gender 
}
