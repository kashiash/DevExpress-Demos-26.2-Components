Imports System

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Scheduler_Reporting
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerDailyStyle)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerDailyStyle)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerDailyStyle)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerDailyStyle, AppointmentDataSource)
            SchedulerDailyStyle.DataBind()

            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerWeeklyStyle)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerWeeklyStyle)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerWeeklyStyle)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerWeeklyStyle, AppointmentDataSource)
            SchedulerWeeklyStyle.DataBind()

            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerMonthlyStyle)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerMonthlyStyle)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerMonthlyStyle)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerMonthlyStyle, AppointmentDataSource)
            SchedulerMonthlyStyle.DataBind()
        End Sub
    End Class
End Namespace
