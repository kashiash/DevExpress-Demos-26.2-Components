Imports System
Imports System.Collections.Generic
Imports System.Web
Imports System.Web.SessionState

Namespace DevExpress.Web.Demos.Bootstrap
    Public Class CompanyEmployee
        Public Sub New()
        End Sub
        Public Sub New(ByVal _id As Integer)
            Me.New(_id, "", "")
        End Sub
        Public Sub New(ByVal _id As Integer, ByVal _fullName As String, ByVal _roles As String)
            ID = _id
            FullName = _fullName
            Roles = _roles
        End Sub

        Public Property ID() As Integer
        Public Property FullName() As String
        Public Property Roles() As String

        Friend Sub Assign(ByVal employeeData As CompanyEmployee)
            FullName = employeeData.FullName
            Roles = employeeData.Roles
        End Sub
    End Class

    Public Class CompanyEmployeeRole
        Public Sub New()
        End Sub
        Public Sub New(ByVal _id As Integer)
            Me.New(_id, "")
        End Sub
        Public Sub New(ByVal _id As Integer, ByVal _name As String)
            ID = _id
            Name = _name
        End Sub

        Public Property ID() As Integer
        Public Property Name() As String
    End Class

    Public Class CompanyEmployeeProvider
        Private ReadOnly Property Session() As HttpSessionState
            Get
                Return HttpContext.Current.Session
            End Get
        End Property

        Private Const EmployeesSessionName As String = "DXCompanyEmployeeProviderData"
        Private Const RolesSessionName As String = "DXCompanyEmployeeRoleProviderData"

        Public Function GetEmployees() As List(Of CompanyEmployee)
            If Session(EmployeesSessionName) Is Nothing Then
                Session(EmployeesSessionName) = CreateEmployeesData()
            End If
            Return DirectCast(Session(EmployeesSessionName), List(Of CompanyEmployee))
        End Function

        Public Function GetEmployeeRoles() As List(Of CompanyEmployeeRole)
            If Session(RolesSessionName) Is Nothing Then
                Session(RolesSessionName) = CreateEmployeeRolesData()
            End If
            Return DirectCast(Session(RolesSessionName), List(Of CompanyEmployeeRole))
        End Function

        Private Function CreateEmployeesData() As List(Of CompanyEmployee)
            Dim employees As New List(Of CompanyEmployee)()
            Dim roles As List(Of CompanyEmployeeRole) = GetEmployeeRoles()
            employees.Add(New CompanyEmployee(employees.Count + 1, "Andrew Fuller", String.Join(",", roles(0).Name, roles(3).Name)))
            employees.Add(New CompanyEmployee(employees.Count + 1, "Anne Dodsworth", roles(2).Name))
            employees.Add(New CompanyEmployee(employees.Count + 1, "Janet Leverling", String.Join(",", roles(4).Name, roles(8).Name, roles(9).Name)))
            employees.Add(New CompanyEmployee(employees.Count + 1, "Laura Callahan", roles(9).Name))
            employees.Add(New CompanyEmployee(employees.Count + 1, "Margaret Peacock", String.Join(",", roles(1).Name, roles(8).Name)))
            employees.Add(New CompanyEmployee(employees.Count + 1, "Michael Suyama", String.Join(",", roles(7).Name, roles(5).Name)))
            employees.Add(New CompanyEmployee(employees.Count + 1, "Nancy Davolio", String.Join(",", roles(3).Name, roles(4).Name)))
            employees.Add(New CompanyEmployee(employees.Count + 1, "Robert King", String.Join(",", roles(6).Name, roles(5).Name)))
            employees.Add(New CompanyEmployee(employees.Count + 1, "Steven Buchanan", roles(4).Name))
            Return employees
        End Function

        Private Function CreateEmployeeRolesData() As List(Of CompanyEmployeeRole)
            Dim roles As New List(Of CompanyEmployeeRole)()
            roles.Add(New CompanyEmployeeRole(roles.Count + 1, "Administrator"))
            roles.Add(New CompanyEmployeeRole(roles.Count + 1, "Developer"))
            roles.Add(New CompanyEmployeeRole(roles.Count + 1, "HR Manager"))
            roles.Add(New CompanyEmployeeRole(roles.Count + 1, "Marketing Manager"))
            roles.Add(New CompanyEmployeeRole(roles.Count + 1, "Product Manager"))
            roles.Add(New CompanyEmployeeRole(roles.Count + 1, "Sales Manager"))
            roles.Add(New CompanyEmployeeRole(roles.Count + 1, "Support Engineer"))
            roles.Add(New CompanyEmployeeRole(roles.Count + 1, "Team Leader"))
            roles.Add(New CompanyEmployeeRole(roles.Count + 1, "Technical Evangelist"))
            roles.Add(New CompanyEmployeeRole(roles.Count + 1, "Technical Writer"))
            Return roles
        End Function

        Public Sub UpdateEmployee(ByVal employee As CompanyEmployee)
            Dim list As List(Of CompanyEmployee) = GetEmployees()
            For Each item As CompanyEmployee In list
                If Integer.Equals(item.ID, employee.ID) Then
                    item.Assign(employee)
                    Return
                End If
            Next item
        End Sub
    End Class
End Namespace
