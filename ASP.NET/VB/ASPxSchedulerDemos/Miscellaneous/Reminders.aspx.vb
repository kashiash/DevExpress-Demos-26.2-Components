Imports System
Imports System.Web.UI
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.Web.ASPxScheduler.Internal
Imports DevExpress.XtraScheduler
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Miscellaneous_Reminders
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, ASPxScheduler1)
            DataHelper.SetupCustomEventsMappings(ASPxScheduler1)
            DataHelper.ProvideRowInsertion(ASPxScheduler1, schedulerDataSource.AppointmentDataSource)
            schedulerDataSource.AttachTo(ASPxScheduler1)
        End Sub
        Protected Sub SPxScheduler1_OnBeforeExecuteCallbackCommand(ByVal sender As Object, ByVal e As SchedulerCallbackCommandEventArgs)
            If e.CommandId = "CREATAPTWR" Then
                e.Command = New CreateAppointmentWithReminderCallbackCommand(ASPxScheduler1)
            End If
        End Sub
    End Class

    #Region "CreateAppointmentWithReminderCallbackCommand"
    Public Class CreateAppointmentWithReminderCallbackCommand
        Inherits SchedulerCallbackCommand

        Public Sub New(ByVal control As DevExpress.Web.ASPxScheduler.ASPxScheduler)
            MyBase.New(control)
        End Sub

        Public Overrides ReadOnly Property Id() As String
            Get
                Return "CREATAPTWR"
            End Get
        End Property
        Public Overrides ReadOnly Property RequiresControlHierarchy() As Boolean
            Get
                Return True
            End Get
        End Property

        Protected Overrides Sub ParseParameters(ByVal parameters As String)
            ' do nothing
        End Sub
        Protected Overrides Sub ExecuteCore()
            Dim nowTime As Date = Date.Now
            Dim now As New Date(nowTime.Year, nowTime.Month, nowTime.Day, nowTime.Hour, nowTime.Minute, nowTime.Second)
            now = now.Add(TimeSpan.FromMinutes(5).Add(TimeSpan.FromSeconds(5)))
            Dim apt As Appointment = Control.Storage.CreateAppointment(AppointmentType.Normal)
            apt.Start = now
            apt.Duration = TimeSpan.FromHours(2)
            apt.Subject = "Appointment with Reminder"
            apt.HasReminder = True
            apt.Reminder.TimeBeforeStart = TimeSpan.FromMinutes(5)
            apt.ResourceId = EmptyResourceId.Id
            apt.StatusKey = CInt((AppointmentStatusType.Busy))
            apt.LabelKey = 1
            Control.Storage.Appointments.Add(apt)
            Control.Start = Date.Today
        End Sub
    End Class
    #End Region
End Namespace
