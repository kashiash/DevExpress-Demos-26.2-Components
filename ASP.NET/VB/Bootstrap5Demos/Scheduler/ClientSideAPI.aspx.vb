Imports System

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Scheduler_ClientSideAPI
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerClientSideEvents)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerClientSideEvents)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerClientSideEvents)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerClientSideEvents, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerClientSideEvents)
            SchedulerDataHelper.SetupLabels(SchedulerClientSideEvents)
            SchedulerClientSideEvents.DataBind()

            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerAppointmentSelectionAPI)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerAppointmentSelectionAPI)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerAppointmentSelectionAPI)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerAppointmentSelectionAPI, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerAppointmentSelectionAPI)
            SchedulerDataHelper.SetupLabels(SchedulerAppointmentSelectionAPI)
            SchedulerAppointmentSelectionAPI.DataBind()

            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerActiveViewChangingAPI)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerActiveViewChangingAPI)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerActiveViewChangingAPI)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerActiveViewChangingAPI, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerActiveViewChangingAPI)
            SchedulerDataHelper.SetupLabels(SchedulerActiveViewChangingAPI)
            SchedulerActiveViewChangingAPI.DataBind()
        End Sub
    End Class
End Namespace
