Imports System
Imports System.Web.UI
Imports DevExpress.Web.ASPxScheduler
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Miscellaneous_FloatingActionButton
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, DemoScheduler)
            DataHelper.SetupDefaultMappings(DemoScheduler)
            DataHelper.ProvideRowInsertion(DemoScheduler, AppointmentDataSource)
            DataHelper.SetupStatuses(DemoScheduler)
            DataHelper.SetupLabels(DemoScheduler)

            DemoScheduler.DataBind()
        End Sub

        Protected Sub DemoScheduler_CustomCallback(ByVal sender As Object, ByVal e As DevExpress.Web.CallbackEventArgsBase)
            If e.Parameter = "Scale1Hour" Then
                TryCast(DemoScheduler.ActiveView, DayView).TimeScale = New TimeSpan(1, 0, 0)
            ElseIf e.Parameter = "Scale30Minutes" Then
                TryCast(DemoScheduler.ActiveView, DayView).TimeScale = New TimeSpan(0, 30, 0)
            ElseIf e.Parameter = "Scale15Minutes" Then
                TryCast(DemoScheduler.ActiveView, DayView).TimeScale = New TimeSpan(0, 15, 0)
            End If
        End Sub
    End Class
End Namespace
