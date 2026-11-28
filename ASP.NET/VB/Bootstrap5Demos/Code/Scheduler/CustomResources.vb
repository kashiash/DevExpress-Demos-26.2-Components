Imports System
Imports System.Collections
Imports System.ComponentModel

Namespace DevExpress.Web.Demos.Bootstrap
    <Serializable>
    Public Class SchedulerCustomResourceList
        Inherits BindingList(Of SchedulerCustomResource)

        Public Sub AddRange(ByVal resources As SchedulerCustomResourceList)
            For Each customResource As SchedulerCustomResource In resources
                Me.Add(customResource)
            Next customResource
        End Sub
        Public Function GetResourceIndex(ByVal resourceId As Object) As Integer
            For i As Integer = 0 To Count - 1
                If Me(i).ID Is resourceId Then
                    Return i
                End If
            Next i
            Return -1
        End Function
    End Class
    Public Class SchedulerCustomResourceDataSource

        Private resources_Renamed As SchedulerCustomResourceList
        Public Sub New(ByVal resources As SchedulerCustomResourceList)
            If resources Is Nothing Then
                DevExpress.XtraScheduler.Native.Exceptions.ThrowArgumentNullException("resources")
            End If
            Me.resources_Renamed = resources
        End Sub
        Public Sub New()
            Me.New(New SchedulerCustomResourceList())
        End Sub
        Public Property Resources() As SchedulerCustomResourceList
            Get
                Return resources_Renamed
            End Get
            Set(ByVal value As SchedulerCustomResourceList)
                resources_Renamed = value
            End Set
        End Property

        #Region "ObjectDataSource methods"
        Public Sub InsertMethodHandler(ByVal customResource As SchedulerCustomResource)
            Resources.Add(customResource)
        End Sub
        Public Sub DeleteMethodHandler(ByVal customResource As SchedulerCustomResource)
            Dim resourceIndex As Integer = Resources.GetResourceIndex(customResource.ID)
            If resourceIndex >= 0 Then
                Resources.RemoveAt(resourceIndex)
            End If
        End Sub
        Public Sub UpdateMethodHandler(ByVal customResource As SchedulerCustomResource)
            Dim resourceIndex As Integer = Resources.GetResourceIndex(customResource.ID)
            If resourceIndex >= 0 Then
                Resources.RemoveAt(resourceIndex)
                Resources.Insert(resourceIndex, customResource)
            End If
        End Sub
        Public Function SelectMethodHandler() As IEnumerable
            Dim result As New SchedulerCustomResourceList()
            result.AddRange(Resources)
            Return result
        End Function
        #End Region
    End Class

    <Serializable>
    Public Class SchedulerCustomResource

        Private id_Renamed As Object

        Private caption_Renamed As String

        Public Sub New()
        End Sub

        Public Property ID() As Object
            Get
                Return id_Renamed
            End Get
            Set(ByVal value As Object)
                id_Renamed = value
            End Set
        End Property
        Public Property Caption() As String
            Get
                Return caption_Renamed
            End Get
            Set(ByVal value As String)
                caption_Renamed = value
            End Set
        End Property
    End Class
End Namespace
