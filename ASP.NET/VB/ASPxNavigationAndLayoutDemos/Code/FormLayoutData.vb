Imports System
Imports System.ComponentModel
Imports System.ComponentModel.DataAnnotations

Namespace DevExpress.Web.Demos
    Public Enum Gender
        Male = 0
        Female = 1
    End Enum
    Public Class Person
        <Browsable(False)>
        Public Property ID() As Integer
        <DisplayFormat(NullDisplayText := "First Name"), Required(ErrorMessage := "First Name is required")>
        Public Property FirstName() As String
        <DisplayFormat(NullDisplayText := "Last Name"), Required(ErrorMessage := "Last Name is required")>
        Public Property LastName() As String
        <Required(ErrorMessage := "Email is required"), RegularExpression("\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*")>
        Public Property Email() As String
        Public Property Gender() As Gender
        <Range(GetType(Date), "01/01/1945", "01/01/2000"), DisplayFormat(NullDisplayText := "N/A", DataFormatString := "dd MMMM yyyy")>
        Public Property BirthDate() As Date?
        Public Property Country() As String
        Public Property Address() As String
        Public Property PhoneNumber() As String
    End Class
End Namespace
