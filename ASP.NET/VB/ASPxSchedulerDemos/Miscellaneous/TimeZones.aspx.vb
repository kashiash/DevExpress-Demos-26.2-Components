Imports System
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.XtraScheduler
Imports DevExpress.XtraScheduler.Native
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Miscellaneous_TimeZones
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            timeZoneEdit1.Theme = DemoHelper.Instance.Theme
            ASPxLabel1.Theme = DemoHelper.Instance.Theme
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, ASPxScheduler1)
            SchedulerDemoUtils.ApplyWorkTime(Me, ASPxScheduler1)
            DataHelper.SetupDefaultMappings(ASPxScheduler1)
            DataHelper.ProvideRowInsertion(ASPxScheduler1, AppointmentDataSource)
            DataHelper.SetupStatuses(ASPxScheduler1)
            DataHelper.SetupLabels(ASPxScheduler1)
            ASPxScheduler1.DataBind()

            UpdateTimeRulers()
        End Sub
        Protected Sub ASPxScheduler1_AfterExecuteCallbackCommand(ByVal sender As Object, ByVal e As SchedulerCallbackCommandEventArgs)
            If e.CommandId = SchedulerCallbackCommandId.ChangeTimeZone Then
                UpdateTimeRulers()
            End If
        End Sub
        Private Sub UpdateTimeRulers()
            ASPxScheduler1.BeginUpdate()
            Try
                UpdateClientTimeRuler(ASPxScheduler1.DayView)
                UpdateClientTimeRuler(ASPxScheduler1.WorkWeekView)
                UpdateClientTimeRuler(ASPxScheduler1.FullWeekView)
                UpdateServerTimeRuler(ASPxScheduler1.DayView)
                UpdateServerTimeRuler(ASPxScheduler1.WorkWeekView)
                UpdateServerTimeRuler(ASPxScheduler1.FullWeekView)
            Finally
                ASPxScheduler1.EndUpdate()
            End Try
        End Sub
        Private Sub UpdateClientTimeRuler(ByVal view As DevExpress.Web.ASPxScheduler.DayView)
            Dim ruler As TimeRuler = view.TimeRulers(2)
            Dim tzId As String = ASPxScheduler1.OptionsBehavior.ClientTimeZoneId
            Dim tzi As TimeZoneInfo = TimeZoneInfo.FindSystemTimeZoneById(tzId)
            ruler.TimeZoneId = tzId
            ruler.Caption = String.Format("Client: {0}", tzi.DisplayName)
        End Sub
        Private Sub UpdateServerTimeRuler(ByVal view As DevExpress.Web.ASPxScheduler.DayView)
            Dim ruler As TimeRuler = view.TimeRulers(1)
            ruler.TimeZoneId = TimeZoneInfo.Local.Id
        End Sub
    End Class
End Namespace
