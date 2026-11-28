Imports System
Imports System.Web.UI.WebControls
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.XtraScheduler
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class DataBinding_ListBoundMode
        Inherits System.Web.UI.Page

        Private ReadOnly Property Storage() As ASPxSchedulerStorage
            Get
                Return ASPxScheduler1.Storage
            End Get
        End Property

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, ASPxScheduler1)
            SetupMappings()
            SchedulerDemoUtils.FillResources(Storage, 5)

            ASPxScheduler1.AppointmentDataSource = appointmentDataSource
            ASPxScheduler1.DataBind()
        End Sub
        Private Sub SetupMappings()
            Dim mappings As ASPxAppointmentMappingInfo = Storage.Appointments.Mappings
            Storage.BeginUpdate()
            Try
                mappings.AppointmentId = "ID"
                mappings.Start = "StartTime"
                mappings.End = "EndTime"
                mappings.Subject = "Subject"
                mappings.AllDay = "AllDay"
                mappings.Description = "Description"
                mappings.Label = "Label"
                mappings.Location = "Location"
                mappings.RecurrenceInfo = "RecurrenceInfo"
                mappings.ReminderInfo = "ReminderInfo"
                mappings.ResourceId = "OwnerId"
                mappings.Status = "Status"
                mappings.Type = "EventType"
            Finally
                Storage.EndUpdate()
            End Try
        End Sub

        Protected Sub appointmentsDataSource_ObjectCreated(ByVal sender As Object, ByVal e As ObjectDataSourceEventArgs)
            e.ObjectInstance = New CustomEventDataSource(GetCustomEvents())
        End Sub
        Private Function GetCustomEvents() As CustomEventList

            Dim events_Renamed As CustomEventList = TryCast(Session("ListBoundModeObjects"), CustomEventList)
            If events_Renamed Is Nothing Then
                events_Renamed = DataHelper.GenerateCustomEventList(Storage)
                Session("ListBoundModeObjects") = events_Renamed
            End If
            Return events_Renamed
        End Function
    End Class
End Namespace
