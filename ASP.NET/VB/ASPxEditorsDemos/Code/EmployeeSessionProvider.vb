Imports System
Imports System.Collections.Generic
Imports System.Web
Imports System.Web.SessionState
Imports System.Linq

Namespace DevExpress.Web.Demos
    Public Class EmployeeEntry
        Public Sub New()
        End Sub
        Public Sub New(ByVal id As String, ByVal firstName As String, ByVal lastName As String, ByVal hireDate As Date, ByVal employerId As String)
            Me.ID = id
            Me.FirstName = firstName
            Me.LastName = lastName
            Me.HireDate = hireDate
            Me.EmployerID = employerId
        End Sub
        Private privateID As String
        Public Property ID() As String
            Get
                Return privateID
            End Get
            Private Set(ByVal value As String)
                privateID = value
            End Set
        End Property
        Private privateEmployerID As String
        Public Property EmployerID() As String
            Get
                Return privateEmployerID
            End Get
            Private Set(ByVal value As String)
                privateEmployerID = value
            End Set
        End Property
        Private privateFirstName As String
        Public Property FirstName() As String
            Get
                Return privateFirstName
            End Get
            Private Set(ByVal value As String)
                privateFirstName = value
            End Set
        End Property
        Private privateLastName As String
        Public Property LastName() As String
            Get
                Return privateLastName
            End Get
            Private Set(ByVal value As String)
                privateLastName = value
            End Set
        End Property
        Private privateHireDate As Date
        Public Property HireDate() As Date
            Get
                Return privateHireDate
            End Get
            Private Set(ByVal value As Date)
                privateHireDate = value
            End Set
        End Property
        Public Sub Assign(ByVal source As EmployeeEntry)
            FirstName = source.FirstName
            LastName = source.LastName
            HireDate = source.HireDate
            EmployerID = source.EmployerID
        End Sub
    End Class

    Public NotInheritable Class EmployeeSessionProvider

        Private Sub New()
        End Sub
        Private Const Key As String = "DxEmployeeSessionProvider"

        Private Shared Function CreateData() As List(Of EmployeeEntry)
            Dim result As New List(Of EmployeeEntry)()
            result.Add(New EmployeeEntry(GenerateNewID(), "Nancy", "Davolio", New Date(1992, 5, 1), GetEmployerId(result)))
            result.Add(New EmployeeEntry(GenerateNewID(), "Andrew", "Fuller", New Date(1992, 8, 14), GetEmployerId(result)))
            result.Add(New EmployeeEntry(GenerateNewID(), "Janet", "Leverling", New Date(1992, 4, 1), GetEmployerId(result)))
            result.Add(New EmployeeEntry(GenerateNewID(), "Margaret", "Peacock", New Date(1993, 5, 3), GetEmployerId(result)))
            result.Add(New EmployeeEntry(GenerateNewID(), "Steven", "Buchanan", New Date(1993, 10, 17), GetEmployerId(result)))
            result.Add(New EmployeeEntry(GenerateNewID(), "Michael", "Suyama", New Date(1993, 10, 17), GetEmployerId(result)))
            result.Add(New EmployeeEntry(GenerateNewID(), "Robert", "King", New Date(1994, 1, 2), GetEmployerId(result)))
            result.Add(New EmployeeEntry(GenerateNewID(), "Laura", "Callahan", New Date(1994, 3, 5), GetEmployerId(result)))
            result.Add(New EmployeeEntry(GenerateNewID(), "Anne", "Dodsworth", New Date(1994, 11, 15), GetEmployerId(result)))
            Return result
        End Function
        Private Shared Function GetEmployerId(ByVal existingEmployees As List(Of EmployeeEntry)) As String
            If Not existingEmployees.Any() Then
                Return ""
            End If
            Return existingEmployees(CInt(existingEmployees.Count \ 3)).ID
        End Function
        Private Shared Function GenerateNewID() As String
            Return Guid.NewGuid().ToString()
        End Function

        Public Shared Function [Select]() As IEnumerable(Of EmployeeEntry)
            Dim session As HttpSessionState = HttpContext.Current.Session
            If session(Key) Is Nothing Then
                session(Key) = CreateData()
            End If
            Return DirectCast(session(Key), List(Of EmployeeEntry))
        End Function
    End Class
End Namespace
