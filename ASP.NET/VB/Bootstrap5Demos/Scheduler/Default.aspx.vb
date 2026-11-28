Imports System
Imports System.Web.UI
Imports DevExpress.Web.Demos.Bootstrap

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Scheduler_Overview
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerOverview)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerOverview)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerOverview)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerOverview, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerOverview)
            SchedulerDataHelper.SetupLabels(SchedulerOverview)
            SchedulerOverview.DataBind()
        End Sub
    End Class
End Namespace
