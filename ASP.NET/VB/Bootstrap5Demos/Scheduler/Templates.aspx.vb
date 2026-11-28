Imports System
Imports System.IO
Imports System.Linq
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Scheduler_Templates
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerAppointmentTemplate)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerAppointmentTemplate)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerAppointmentTemplate)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerAppointmentTemplate, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerAppointmentTemplate)
            SchedulerDataHelper.SetupLabels(SchedulerAppointmentTemplate)
            SchedulerAppointmentTemplate.DataBind()

            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerDateHeaderTemplate)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerDateHeaderTemplate)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerDateHeaderTemplate)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerDateHeaderTemplate, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerDateHeaderTemplate)
            SchedulerDataHelper.SetupLabels(SchedulerDateHeaderTemplate)
            SchedulerDateHeaderTemplate.DataBind()

            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerResourceHeaderTemplate)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerResourceHeaderTemplate)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerResourceHeaderTemplate)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerResourceHeaderTemplate, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerResourceHeaderTemplate)
            SchedulerDataHelper.SetupLabels(SchedulerResourceHeaderTemplate)
            SchedulerResourceHeaderTemplate.DataBind()
        End Sub
    End Class
End Namespace
