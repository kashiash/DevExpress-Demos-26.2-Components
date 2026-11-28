Imports System
Imports System.Collections.Generic
Imports System.Web
Imports System.Web.SessionState

Namespace DevExpress.Web.Demos.Bootstrap
    Public Class Person
        Public Sub New()
        End Sub
        Public Sub New(ByVal _id As Integer)
            Id = _id
        End Sub
        Public Sub New(ByVal _id As Integer, ByVal _firstName As String, ByVal _lastName As String, ByVal _age As Integer, ByVal _email As String, ByVal _arrivalDate As Date, ByVal _photo As String)
            Me.New(_id)
            FirstName = _firstName
            LastName = _lastName
            Age = _age
            Email = _email
            ArrivalDate = _arrivalDate
            Photo = _photo
        End Sub

        Public Property Id() As Integer
        Public Property FirstName() As String
        Public Property LastName() As String
        Public Property Email() As String
        Public Property Age() As Integer
        Public Property ArrivalDate() As Date
        Public Property Photo() As String

        Friend Sub Assign(ByVal data As Person)
            FirstName = data.FirstName
            LastName = data.LastName
            Email = data.Email
            Age = data.Age
            ArrivalDate = data.ArrivalDate
        End Sub
    End Class
    Public Class PersonProvider
        Private ReadOnly Property Session() As HttpSessionState
            Get
                Return HttpContext.Current.Session
            End Get
        End Property

        Private Const SessionName As String = "DXPersonProviderData"

        Public Function GetList() As List(Of Person)
            If Session(SessionName) Is Nothing Then
                Session(SessionName) = CreateData()
            End If
            Return DirectCast(Session(SessionName), List(Of Person))
        End Function

        Private Function CreateData() As List(Of Person)
            Dim list As New List(Of Person)()
            list.Add(New Person(list.Count + 1, "Andrew", "Fuller", 42, "andrew.fuller@devexpress.com", Date.Today.AddDays(-32), "Andrew_Fuller.jpg"))
            list.Add(New Person(list.Count + 1, "Margaret", "Peackop", 48, "margaret.peackop.devexpress.com", Date.Today.AddDays(6), "Margaret_Peackop.jpg"))
            list.Add(New Person(list.Count + 1, "Nancy", "Davolio", 34, "nancy.davolio@devexpress.com", Date.Today.AddDays(4), "Nancy_Davolio.jpg"))
            list.Add(New Person(list.Count + 1, "Robert", "King", 29, "robert.king@devexpress.com", Date.Today.AddDays(5), "Robert_King.jpg"))
            list.Add(New Person(list.Count + 1, "Anne", "Dodsworth", 17, "anne.dodsworth@devexpress.com", Date.Today.AddDays(4), "Anne_Dodsworth.jpg"))
            Return list
        End Function

        Public Sub Insert(ByVal data As Person)
            GetList().Add(data)
            data.Id = GetList().Count
        End Sub

        Public Sub Update(ByVal data As Person)
            Dim list As List(Of Person) = GetList()
            For Each item As Person In list
                If item.Id = data.Id Then
                    item.Assign(data)
                    Return
                End If
            Next item
        End Sub
    End Class
End Namespace
