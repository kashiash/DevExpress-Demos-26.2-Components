Imports System

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Scheduler_Miscellaneous
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerTimeZones)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerTimeZones)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerTimeZones)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerTimeZones, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerTimeZones)
            SchedulerDataHelper.SetupLabels(SchedulerTimeZones)
            SchedulerTimeZones.DataBind()

            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerReminders, True)
            SchedulerDataHelper.SetupCustomEventsMappings(SchedulerReminders)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerReminders, DataSourceReminders.AppointmentDataSource)
            DataSourceReminders.AttachTo(SchedulerReminders, True)
            SchedulerReminders.DataBind()

            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerResourceSharing)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerResourceSharing)
            SchedulerDataHelper.SetupCustomEventsMappings(SchedulerResourceSharing)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerResourceSharing, DataSourceResourceSharing.AppointmentDataSource)
            DataSourceResourceSharing.AttachTo(SchedulerResourceSharing)
            SchedulerResourceSharing.DataBind()

            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerFloatingActionButton)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerFloatingActionButton)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerFloatingActionButton)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerFloatingActionButton, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerFloatingActionButton)
            SchedulerDataHelper.SetupLabels(SchedulerFloatingActionButton)
            SchedulerFloatingActionButton.DataBind()
        End Sub
    End Class
End Namespace
