Imports System
Imports System.Collections.Generic
Imports System.Web
Imports System.Web.SessionState

Namespace DevExpress.Web.Demos.Bootstrap
    Public Class Meeting
        Public Sub New()
        End Sub
        Public Sub New(ByVal _id As Integer)
            Me.New(_id, "", Nothing, Nothing)
        End Sub
        Public Sub New(ByVal _id As Integer, ByVal _name As String, ByVal _startTime? As Date, ByVal _endTime? As Date)
            ID = _id
            Name = _name
            StartTime = _startTime
            EndTime = _endTime
        End Sub

        Public Property ID() As Integer
        Public Property Name() As String
        Public ReadOnly Property PlannedDate() As Date?
            Get
                If StartTime IsNot Nothing Then
                    Return CDate(StartTime).Date
                End If
                Return Nothing
            End Get
        End Property
        Public Property StartTime() As Date?
        Public Property EndTime() As Date?

        Friend Sub Assign(ByVal meetingData As Meeting)
            Name = meetingData.Name
            StartTime = meetingData.StartTime
            EndTime = meetingData.EndTime
        End Sub
    End Class

    Public Class MeetingProvider
        Private ReadOnly Property Session() As HttpSessionState
            Get
                Return HttpContext.Current.Session
            End Get
        End Property

        Private Const MeetingsSessionName As String = "DXMeetingProviderData"

        Public Function GetMeetings() As List(Of Meeting)
            If Session(MeetingsSessionName) Is Nothing Then
                Session(MeetingsSessionName) = CreateMeetingsData()
            End If
            Return DirectCast(Session(MeetingsSessionName), List(Of Meeting))
        End Function

        Private Function CreateMeetingsData() As List(Of Meeting)
            Dim meetingDayCount As Integer = 5
            Dim meetingDates(meetingDayCount - 1) As Date
            Dim meetingDate As Date = Date.Now.Date.AddDays(1)
            Dim index As Integer = 0
            Do While index < meetingDayCount
                If meetingDate.DayOfWeek <> DayOfWeek.Saturday AndAlso meetingDate.DayOfWeek <> DayOfWeek.Sunday Then
                    meetingDates(index) = meetingDate
                    index += 1
                End If
                meetingDate = meetingDate.AddDays(1)
            Loop

            Dim meetings As New List(Of Meeting)()
            meetings.Add(New Meeting(meetings.Count + 1, "Sprint Planning", meetingDates(0).AddHours(14), meetingDates(0).AddHours(16)))
            meetings.Add(New Meeting(meetings.Count + 1, "Daily Standup", meetingDates(1).AddHours(9).AddMinutes(15), meetingDates(1).AddHours(9).AddMinutes(30)))
            meetings.Add(New Meeting(meetings.Count + 1, "Daily Standup", meetingDates(2).AddHours(9).AddMinutes(15), meetingDates(2).AddHours(9).AddMinutes(30)))
            meetings.Add(New Meeting(meetings.Count + 1, "Daily Standup", meetingDates(3).AddHours(9).AddMinutes(15), meetingDates(3).AddHours(9).AddMinutes(30)))
            meetings.Add(New Meeting(meetings.Count + 1, "Sprint Review", meetingDates(4).AddHours(14), meetingDates(4).AddHours(15)))
            meetings.Add(New Meeting(meetings.Count + 1, "Sprint Retrospective", meetingDates(4).AddHours(15), meetingDates(4).AddHours(16)))
            Return meetings
        End Function
    End Class
End Namespace
