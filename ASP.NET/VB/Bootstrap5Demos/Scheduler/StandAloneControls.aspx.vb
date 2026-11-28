Imports System

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Scheduler_StandAloneControls
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerDateNavigator)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerDateNavigator)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerDateNavigator)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerDateNavigator, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerDateNavigator)
            SchedulerDataHelper.SetupLabels(SchedulerDateNavigator)
            SchedulerDateNavigator.DataBind()

            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerResourceNavigator)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerResourceNavigator)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerResourceNavigator)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerResourceNavigator, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerResourceNavigator)
            SchedulerDataHelper.SetupLabels(SchedulerResourceNavigator)
            SchedulerResourceNavigator.DataBind()

            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerViewNavigator)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerViewNavigator)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerViewNavigator)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerViewNavigator, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerViewNavigator)
            SchedulerDataHelper.SetupLabels(SchedulerViewNavigator)
            SchedulerViewNavigator.DataBind()

            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerViewSelector)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerViewSelector)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerViewSelector)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerViewSelector, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerViewSelector)
            SchedulerDataHelper.SetupLabels(SchedulerViewSelector)
            SchedulerViewSelector.DataBind()
        End Sub
    End Class
End Namespace
