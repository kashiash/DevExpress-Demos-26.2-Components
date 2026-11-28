Imports System
Imports System.IO
Imports System.Web.UI
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.Web.ASPxScheduler.Internal
Imports DevExpress.XtraScheduler
Imports DevExpress.XtraScheduler.iCalendar
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class iCalendar_iCalendarExport
        Inherits System.Web.UI.Page

    Protected Sub Page_Init()
        DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
        ASPxButton1.Theme = DemoHelper.Instance.Theme
    End Sub
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
        SchedulerDemoUtils.ApplyDefaults(Me, ASPxScheduler1)
        DataHelper.SetupCustomEventsMappings(ASPxScheduler1)
        DataHelper.ProvideRowInsertion(ASPxScheduler1, DataSource1.AppointmentDataSource)
        DataSource1.AttachTo(ASPxScheduler1)

        If Request.QueryString.Count = 1 AndAlso Request.QueryString(0) = "DevExpressCalendar.ics" Then
            PostCalendarFile()
        End If
    End Sub
    Private Sub PostCalendarFile()
        Dim exporter As New iCalendarExporter(ASPxScheduler1.Storage)
        Using memoryStream As New MemoryStream()
            exporter.Export(memoryStream)
            Dim responseStream As Stream = Response.OutputStream
            memoryStream.WriteTo(responseStream)
            responseStream.Flush()
        End Using
        Response.ContentType = "text/calendar"
        Response.AddHeader("Content-Disposition", "attachment; filename=DevExpressCalendar.ics")
        Response.End()
    End Sub
    Protected Sub ASPxScheduler1_PopupMenuShowing(ByVal sender As Object, ByVal e As DevExpress.Web.ASPxScheduler.PopupMenuShowingEventArgs)
        Dim menu As ASPxSchedulerPopupMenu = e.Menu
        If menu.MenuId.Equals(SchedulerMenuItemId.AppointmentMenu) Then
            Dim item As New DevExpress.Web.MenuItem("Export Appointment", "ExportAppointment")
            menu.Items.Insert(1, item)
            menu.ClientSideEvents.ItemClick = "function(s, e) { OnMenuClick(s,e); }"
        End If
    End Sub
    Protected Sub ASPxScheduler1_BeforeExecuteCallbackCommand(ByVal sender As Object, ByVal e As DevExpress.Web.ASPxScheduler.SchedulerCallbackCommandEventArgs)
        If e.CommandId = "EXPORTAPT" Then
            e.Command = New ExportAppointmentCallbackCommand(DirectCast(sender, DevExpress.Web.ASPxScheduler.ASPxScheduler))
        End If
    End Sub
    End Class
Public Class ExportAppointmentCallbackCommand
    Inherits SchedulerCallbackCommand

    Public Sub New(ByVal control As DevExpress.Web.ASPxScheduler.ASPxScheduler)
        MyBase.New(control)
    End Sub

    Public Overrides ReadOnly Property Id() As String
        Get
            Return "EXPORTAPT"
        End Get
    End Property
    Protected Overrides Sub ParseParameters(ByVal parameters As String)
    End Sub
    Protected Overrides Sub ExecuteCore()
        PostCalendarFile(Control.SelectedAppointments)
    End Sub
    Private Sub PostCalendarFile(ByVal appointments As AppointmentBaseCollection)
        Dim exporter As New iCalendarExporter(Control.Storage, appointments)
        If appointments.Count = 0 Then
            Return
        End If
        Using memoryStream As New MemoryStream()
                exporter.Export(memoryStream)
                Dim outputStream As Stream = Control.Page.Response.OutputStream
                memoryStream.WriteTo(outputStream)
                outputStream.Flush()
        End Using
            Control.Page.Response.ContentType = "text/calendar"
            Control.Page.Response.AddHeader("Content-Disposition", "attachment; filename=appointment.ics")
            Control.Page.Response.End()
    End Sub

End Class
End Namespace
