Imports DevExpress.Web
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.XtraScheduler
Imports DevExpress.XtraScheduler.Internal.Implementations
Imports System
Imports System.Collections.Generic

Namespace DevExpress.Web.Demos
    Partial Public Class StandaloneControls_StorageControl
        Inherits System.Web.UI.Page

        Private ReadOnly Property Storage() As ASPxSchedulerStorage
            Get
                Return ASPxSchedulerStorageControl1.Storage
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DataHelper.SetupCustomEventsMappings(Storage)

            ASPxSchedulerStorageControl1.AppointmentDataSource = schedulerDataSource.AppointmentDataSource
            ASPxSchedulerStorageControl1.ResourceDataSource = schedulerDataSource.ResourceDataSource
            ASPxSchedulerStorageControl1.DataBind()
        End Sub

        Protected Sub ASPxSchedulerStorageControl1_AppointmentCollectionLoaded(ByVal sender As Object, ByVal e As EventArgs)
            ASPxGridView1.DataSource = GetAppointments()
            ASPxGridView1.DataBind()
        End Sub

        Private Function GetAppointments() As List(Of CustomAppointment)
            Dim result As New List(Of CustomAppointment)()

            Dim appointments As AppointmentBaseCollection = Storage.GetAppointments(Date.Now.AddMonths(-1), Date.Now.AddMonths(1))
            For Each apt As AppointmentInstance In appointments
                If apt.HasReminder Then
                    result.Add(New CustomAppointment(apt))
                End If
            Next apt

            ASPxButton1.ClientEnabled = result.Count < 5

            Return result
        End Function

        Protected Function CreateAppointmentWithReminder() As Appointment
            Dim nowTime As Date = Date.Now
            Dim now As New Date(nowTime.Year, nowTime.Month, nowTime.Day, nowTime.Hour, nowTime.Minute, nowTime.Second)
            now = now.Add(TimeSpan.FromMinutes(5).Add(TimeSpan.FromSeconds(5)))

            Dim apt As Appointment = Storage.CreateAppointment(AppointmentType.Normal)
            apt.Start = now
            apt.Duration = TimeSpan.FromHours(2)
            apt.Subject = String.Format("Appointment with Reminder {0}", Storage.Appointments.Count + 1)
            apt.HasReminder = True
            apt.Reminder.TimeBeforeStart = TimeSpan.FromMinutes(5)
            apt.ResourceId = EmptyResourceId.Id

            Return apt
        End Function

        Protected Sub ASPxCallbackPanel1_Callback(ByVal sender As Object, ByVal e As CallbackEventArgsBase)
            Storage.Appointments.Add(CreateAppointmentWithReminder())

            ASPxGridView1.DataSource = GetAppointments()
            ASPxGridView1.DataBind()
        End Sub

        Public Class CustomAppointment
            Private apt As AppointmentInstance

            Public Sub New(ByVal apt As AppointmentInstance)
                Me.apt = apt
            End Sub

            Public ReadOnly Property ID() As Object
                Get
                    Return apt.Id
                End Get
            End Property
            Public ReadOnly Property Subject() As String
                Get
                    Return apt.Subject
                End Get
            End Property
            Public ReadOnly Property AlertTime() As String
                Get
                    Return If(apt.Reminder IsNot Nothing, apt.Reminder.AlertTime.ToLongTimeString(), String.Empty)
                End Get
            End Property
        End Class
    End Class

End Namespace
