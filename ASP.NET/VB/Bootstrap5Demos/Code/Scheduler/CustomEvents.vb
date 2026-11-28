Imports System
Imports System.Collections
Imports System.ComponentModel

Namespace DevExpress.Web.Demos.Bootstrap
    <Serializable>
    Public Class SchedulerCustomEvent

        Private id_Renamed As Object
        Private start As Date
        Private [end] As Date

        Private subject_Renamed As String

        Private status_Renamed As Integer

        Private description_Renamed As String

        Private label_Renamed As Integer

        Private location_Renamed As String

        Private allday_Renamed As Boolean

        Private eventType_Renamed As Integer

        Private recurrenceInfo_Renamed As String

        Private reminderInfo_Renamed As String

        Private ownerId_Renamed As Object

        Private contactInfo_Renamed As String

        Public Sub New()
        End Sub

        Public Property StartTime() As Date
            Get
                Return start
            End Get
            Set(ByVal value As Date)
                start = value
            End Set
        End Property
        Public Property EndTime() As Date
            Get
                Return [end]
            End Get
            Set(ByVal value As Date)
                [end] = value
            End Set
        End Property
        Public Property Subject() As String
            Get
                Return subject_Renamed
            End Get
            Set(ByVal value As String)
                subject_Renamed = value
            End Set
        End Property
        Public Property Status() As Integer
            Get
                Return status_Renamed
            End Get
            Set(ByVal value As Integer)
                status_Renamed = value
            End Set
        End Property
        Public Property Description() As String
            Get
                Return description_Renamed
            End Get
            Set(ByVal value As String)
                description_Renamed = value
            End Set
        End Property
        Public Property Label() As Integer
            Get
                Return label_Renamed
            End Get
            Set(ByVal value As Integer)
                label_Renamed = value
            End Set
        End Property
        Public Property Location() As String
            Get
                Return location_Renamed
            End Get
            Set(ByVal value As String)
                location_Renamed = value
            End Set
        End Property
        Public Property AllDay() As Boolean
            Get
                Return allday_Renamed
            End Get
            Set(ByVal value As Boolean)
                allday_Renamed = value
            End Set
        End Property
        Public Property EventType() As Integer
            Get
                Return eventType_Renamed
            End Get
            Set(ByVal value As Integer)
                eventType_Renamed = value
            End Set
        End Property
        Public Property RecurrenceInfo() As String
            Get
                Return recurrenceInfo_Renamed
            End Get
            Set(ByVal value As String)
                recurrenceInfo_Renamed = value
            End Set
        End Property
        Public Property ReminderInfo() As String
            Get
                Return reminderInfo_Renamed
            End Get
            Set(ByVal value As String)
                reminderInfo_Renamed = value
            End Set
        End Property
        Public Property OwnerId() As Object
            Get
                Return ownerId_Renamed
            End Get
            Set(ByVal value As Object)
                ownerId_Renamed = value
            End Set
        End Property
        Public Property ID() As Object
            Get
                Return id_Renamed
            End Get
            Set(ByVal value As Object)
                id_Renamed = value
            End Set
        End Property
        Public Property ContactInfo() As String
            Get
                Return contactInfo_Renamed
            End Get
            Set(ByVal value As String)
                contactInfo_Renamed = value
            End Set
        End Property
    End Class
    <Serializable>
    Public Class SchedulerCustomEventList
        Inherits BindingList(Of SchedulerCustomEvent)

        Public Sub AddRange(ByVal events As SchedulerCustomEventList)
            For Each customEvent As SchedulerCustomEvent In events
                Me.Add(customEvent)
            Next customEvent
        End Sub
        Public Function GetEventIndex(ByVal eventId As Object) As Integer
            For i As Integer = 0 To Count - 1
                If Me(i).ID Is eventId Then
                    Return i
                End If
            Next i
            Return -1
        End Function
    End Class

    Public Class SchedulerCustomEventDataSource

        Private events_Renamed As SchedulerCustomEventList
        Public Sub New(ByVal events As SchedulerCustomEventList)
            If events Is Nothing Then
                DevExpress.XtraScheduler.Native.Exceptions.ThrowArgumentNullException("events")
            End If
            Me.events_Renamed = events
        End Sub
        Public Sub New()
            Me.New(New SchedulerCustomEventList())
        End Sub
        Public Property Events() As SchedulerCustomEventList
            Get
                Return events_Renamed
            End Get
            Set(ByVal value As SchedulerCustomEventList)
                events_Renamed = value
            End Set
        End Property

        #Region "ObjectDataSource methods"
        Public Function InsertMethodHandler(ByVal customEvent As SchedulerCustomEvent) As String
            Dim lastInsertedId As String = GenerateId(customEvent)
            customEvent.ID = lastInsertedId
            Events.Add(customEvent)
            Return lastInsertedId
        End Function

        Private Function GenerateId(ByVal customEvent As SchedulerCustomEvent) As String
            Return "a" & customEvent.GetHashCode()
        End Function
        Public Sub DeleteMethodHandler(ByVal customEvent As SchedulerCustomEvent)
            Dim eventIndex As Integer = Events.GetEventIndex(customEvent.ID)
            If eventIndex >= 0 Then
                Events.RemoveAt(eventIndex)
            End If
        End Sub
        Public Sub UpdateMethodHandler(ByVal customEvent As SchedulerCustomEvent)
            Dim eventIndex As Integer = Events.GetEventIndex(customEvent.ID)
            If eventIndex >= 0 Then
                Events.RemoveAt(eventIndex)
                Events.Insert(eventIndex, customEvent)
            End If
        End Sub
        Public Function SelectMethodHandler() As IEnumerable
            Dim result As New SchedulerCustomEventList()
            result.AddRange(Events)
            Return result
        End Function
        #End Region
    End Class
End Namespace
