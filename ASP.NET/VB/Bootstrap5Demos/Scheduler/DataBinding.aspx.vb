Imports System
Imports DevExpress.Web.ASPxScheduler

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Scheduler_DataBinding
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerAppointmentsDataBinding, AppointmentDataBindingDataSource)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerStatusesAndLabels, efAppointmentStatusesAndLabelsDataSource)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerRecurenceInfo, AppointmentSchedulerRecurenceInfoDataSource)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerResourcesDataBinding, AppointmentResourcesDataBindingDataSource)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerFetchAppointments, AppointmentFetchAppointmentsDataSource)
        End Sub
    End Class

End Namespace
