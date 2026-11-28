Imports System
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.Web.Demos.ASPxScheduler
Imports DevExpress.XtraScheduler
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Templates_TimeRulerHeaderTemplate
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, ASPxScheduler1)
            SchedulerDemoUtils.ApplyWorkTime(Me, ASPxScheduler1)
            DataHelper.SetupDefaultMappings(ASPxScheduler1)
            DataHelper.ProvideRowInsertion(ASPxScheduler1, AppointmentDataSource)
            DataHelper.SetupStatuses(ASPxScheduler1)
            DataHelper.SetupLabels(ASPxScheduler1)
            SetTimeRulersProperties()
            ASPxScheduler1.DataBind()
        End Sub
        Private Sub SetTimeRulersProperties()
            For Each ruler As TimeRuler In ASPxScheduler1.DayView.TimeRulers
                ruler.ShowMinutes = True
            Next ruler
        End Sub
        Protected Sub ASPxScheduler1_BeforeExecuteCallbackCommand(ByVal sender As Object, ByVal e As SchedulerCallbackCommandEventArgs)
            If e.CommandId = ChangeTimeZoneCallbackCommand.CommandId Then
                e.Command = New ChangeTimeZoneCallbackCommand(DirectCast(sender, DevExpress.Web.ASPxScheduler.ASPxScheduler))
            End If
        End Sub
    End Class
End Namespace
