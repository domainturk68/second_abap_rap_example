@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'projection view for student'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity zmza_c_student as projection on zmza_i_student
{
    @EndUserText.label: 'Student ID'
    key ID,
    @EndUserText.label: 'ID'
    StudentID,
    @EndUserText.label: 'Firstname'
    Firstname,
    @EndUserText.label: 'Lastname'
    Lastname,
    @EndUserText.label: 'Age'
    Age,
    @EndUserText.label: 'Course'
    Course,
    @EndUserText.label: 'Course duration'
    Courseduration,
    @EndUserText.label: 'Status'
    Status,
    @EndUserText.label: 'Gender'
    Gender,
    GenderDesc,
    Dob,
    Lastchangedat,
    Locallastchangedat,
    /* Associations */
    _academic: redirected to composition child zmza_c_academic,
    _gender
}
