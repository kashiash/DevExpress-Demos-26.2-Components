Imports System
Imports DevExpress.Web.ASPxScheduler

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Scheduler_ViewTypes
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerDayView)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerDayView)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerDayView)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerDayView, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerDayView)
            SchedulerDataHelper.SetupLabels(SchedulerDayView)
            SchedulerDayView.DataBind()

            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerWorkWeekView)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerWorkWeekView)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerWorkWeekView)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerWorkWeekView, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerWorkWeekView)
            SchedulerDataHelper.SetupLabels(SchedulerWorkWeekView)
            SchedulerWorkWeekView.ApplyChanges(ASPxSchedulerChangeAction.NotifyVisibleIntervalsChanged)
            SchedulerWorkWeekView.DataBind()

            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerFullWeekView)
            SchedulerDemoUtils.ApplyWorkTime(Me, SchedulerFullWeekView)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerFullWeekView)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerFullWeekView, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerFullWeekView)
            SchedulerDataHelper.SetupLabels(SchedulerFullWeekView)
            SchedulerFullWeekView.DataBind()

            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerWeekView)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerWeekView)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerWeekView, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerWeekView)
            SchedulerDataHelper.SetupLabels(SchedulerWeekView)
            SchedulerWeekView.DataBind()

            SchedulerDataHelper.SetupDefaultMappings(SchedulerMonthView)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerMonthView, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerMonthView)
            SchedulerDataHelper.SetupLabels(SchedulerMonthView)
            SchedulerMonthView.DataBind()

            SchedulerDemoUtils.ApplyDefaults(Me, SchedulerTimelineView)
            SchedulerDataHelper.SetupDefaultMappings(SchedulerTimelineView)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerTimelineView, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerTimelineView)
            SchedulerDataHelper.SetupLabels(SchedulerTimelineView)
            SchedulerTimelineView.DataBind()

            SchedulerDataHelper.SetupDefaultMappings(SchedulerAgendaView)
            SchedulerDataHelper.ProvideRowInsertion(SchedulerAgendaView, AppointmentDataSource)
            SchedulerDataHelper.SetupStatuses(SchedulerAgendaView)
            SchedulerDataHelper.SetupLabels(SchedulerAgendaView)
            SchedulerAgendaView.DataBind()
        End Sub
    End Class
End Namespace
