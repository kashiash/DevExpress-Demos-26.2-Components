Imports System

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Scheduler_Customization
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerCustomEditForm)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerCustomEditForm)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerCustomEditForm, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerCustomEditForm)
            SchedulerDataHelper.SetupLabels(SchedulerCustomEditForm)
            SchedulerCustomEditForm.DataBind()

            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerCustomAppointments)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerCustomAppointments)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerCustomAppointments)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerCustomAppointments, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerCustomAppointments)
            SchedulerDataHelper.SetupLabels(SchedulerCustomAppointments)
            SchedulerCustomAppointments.DataBind()

            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerCustomContextMenu)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerCustomContextMenu)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerCustomContextMenu)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerCustomContextMenu, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerCustomContextMenu)
            SchedulerDataHelper.SetupLabels(SchedulerCustomContextMenu)
            SchedulerCustomContextMenu.DataBind()
        End Sub
    End Class
End Namespace
