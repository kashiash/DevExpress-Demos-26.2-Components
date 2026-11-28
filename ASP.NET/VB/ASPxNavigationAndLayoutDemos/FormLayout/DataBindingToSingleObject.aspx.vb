Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class FormLayout_DataBindingToSingleObject
        Inherits Page

        Private Const DataObjectName As String = "Person"
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(450)
            If Not IsPostBack Then
                formLayout.DataSource = GetData()
                formLayout.DataBind()
            End If
        End Sub

        Protected Sub submitButton_Click(ByVal sender As Object, ByVal e As EventArgs)
            If DevExpress.Web.ASPxEdit.AreEditorsValid(Me) Then
                UpdateData(CStr(formLayout.GetNestedControlValueByFieldName("FirstName")), CStr(formLayout.GetNestedControlValueByFieldName("LastName")), CType(formLayout.GetNestedControlValueByFieldName("Gender"), Gender), CType(formLayout.GetNestedControlValueByFieldName("BirthDate"), Date?), CStr(formLayout.GetNestedControlValueByFieldName("Country")), CStr(formLayout.GetNestedControlValueByFieldName("Address")), CStr(formLayout.GetNestedControlValueByFieldName("PhoneNumber")), CStr(formLayout.GetNestedControlValueByFieldName("Email")))
            End If
        End Sub

        Private Sub UpdateData(ByVal firstName As String, ByVal lastName As String, ByVal gender As Gender, ByVal birthDate? As Date, ByVal country As String, ByVal address As String, ByVal phoneNumber As String, ByVal email As String)
            Dim person As Person = GetData()
            person.FirstName = firstName
            person.LastName = lastName
            person.Gender = gender
            person.BirthDate = birthDate
            person.Country = country
            person.Address = address
            person.PhoneNumber = phoneNumber
            person.Email = email
        End Sub

        Private Function GetData() As Person
            If Session(DataObjectName) Is Nothing Then
                Session(DataObjectName) = New Person() With {.FirstName = "John", .LastName = "Smith", .Gender = Gender.Male, .BirthDate = New Date(1970, 5, 3), .Email= "JohnSmith@test.com", .Country = "United States", .Address = "City Center Plaza 516 Main St.", .PhoneNumber = "(503) 555-6874"}
            End If
            Return DirectCast(Session(DataObjectName), Person)
        End Function
    End Class
End Namespace
