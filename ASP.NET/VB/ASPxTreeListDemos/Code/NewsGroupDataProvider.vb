Imports System
Imports System.Collections
Imports System.Collections.Generic
Imports System.Web
Imports System.Web.SessionState
Imports System.Web.UI.WebControls
Imports System.Linq
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Public NotInheritable Class NewsGroupDataProvider

        Private Sub New()
        End Sub

        Private Const Key As String = "NewsGroupDataProvider"
        Private Const MaxIDKey As String = "NewsGroupDataProvider_MaxID"

        Private Shared ReadOnly Property Session() As HttpSessionState
            Get
                Return HttpContext.Current.Session
            End Get
        End Property
        Private Shared ReadOnly Property Data() As List(Of Threads)
            Get
                If Session(Key) Is Nothing Then
                    Restore()
                End If
                Return DirectCast(Session(Key), List(Of Threads))
            End Get
        End Property

        Public Shared Property RequireActualizeDates() As Boolean

        Public Shared Function [Select]() As IEnumerable
            Return Data
        End Function

        Public Shared Sub Insert(ByVal item As Threads)
            Data.Add(item)
            item.ID = GetNextID()
        End Sub

        Public Shared Sub Update(ByVal item As Threads)
            Dim storedItem As Threads = FindItem(item.ID)
            Assign(item, storedItem)
        End Sub

        Private Shared Sub Assign(ByVal source As Threads, ByVal target As Threads)
            target.ParentID = source.ParentID
            target.From = source.From
            target.Subject = source.Subject
            target.Text = source.Text
            target.DateCreated = source.DateCreated
            target.HasAttachment = source.HasAttachment
        End Sub

        Public Shared Sub Delete(ByVal item As Threads)
            Dim storedItem As Threads = FindItem(item.ID)
            Data.Remove(storedItem)
        End Sub

        Public Shared Sub Corrupt()
            Dim count As Integer = 0
            For Each item As Threads In Data
                Dim [mod] As Integer = count Mod 5
                If [mod] = 0 Then
                    item.Subject = ""
                End If
                If [mod] = 2 Then
                    item.From = ""
                End If
                If [mod] = 4 Then
                    item.DateCreated = Date.Now.AddYears(-30 - count)
                End If
                count += 1
            Next item
        End Sub

        Public Shared Sub Restore()

            Dim data_Renamed As List(Of Threads) = CreateData()
            Session(Key) = data_Renamed
            Session(MaxIDKey) = data_Renamed.Select(Function(t) t.ID).Max()
        End Sub

        Private Shared Function GetNextID() As Integer
            If Session(MaxIDKey) Is Nothing Then
                Restore()
            End If
            Dim result As Integer = DirectCast(Session(MaxIDKey), Integer) + 1
            Session(MaxIDKey) = result
            Return result
        End Function

        Private Shared Function FindItem(ByVal id As Integer) As Threads
            Return Data.SingleOrDefault(Function(t) t.ID = id)
        End Function

        Private Shared Function CreateData() As List(Of Threads)
            Using context = New NewsGroupsContext()
                Return GetData(context)
            End Using
        End Function

        Public Shared Function GetData(ByVal context As NewsGroupsContext) As List(Of Threads)
            Dim threads = context.Threads.ToList()
            If RequireActualizeDates Then
                Return ActualizeDates(threads)
            End If
            Return threads
        End Function

        Private Shared Function ActualizeDates(ByVal threads As List(Of Threads)) As List(Of Threads)
            threads = threads.Where(Function(t) t.DateCreated.HasValue).ToList()
            Dim maxDate = threads.Max(Function(t) t.DateCreated.Value)
            Dim diff = Date.Now - maxDate
            For Each thread In threads
                If thread.DateCreated.HasValue Then
                    thread.DateCreated = thread.DateCreated.Value.Add(diff)
                End If
            Next thread
            Return threads
        End Function
    End Class
End Namespace
