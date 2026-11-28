using System;
using DevExpress.Web.ASPxScheduler;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Scheduler_ViewTypes : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            SchedulerDemoUtils.ApplyDefaults(this, SchedulerDayView);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerDayView);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerDayView);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerDayView, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerDayView);
            SchedulerDataHelper.SetupLabels(SchedulerDayView);
            SchedulerDayView.DataBind();

            SchedulerDemoUtils.ApplyDefaults(this, SchedulerWorkWeekView);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerWorkWeekView);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerWorkWeekView);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerWorkWeekView, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerWorkWeekView);
            SchedulerDataHelper.SetupLabels(SchedulerWorkWeekView);
            SchedulerWorkWeekView.ApplyChanges(ASPxSchedulerChangeAction.NotifyVisibleIntervalsChanged);
            SchedulerWorkWeekView.DataBind();

            SchedulerDemoUtils.ApplyDefaults(this, SchedulerFullWeekView);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerFullWeekView);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerFullWeekView);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerFullWeekView, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerFullWeekView);
            SchedulerDataHelper.SetupLabels(SchedulerFullWeekView);
            SchedulerFullWeekView.DataBind();

            SchedulerDemoUtils.ApplyDefaults(this, SchedulerWeekView);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerWeekView);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerWeekView, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerWeekView);
            SchedulerDataHelper.SetupLabels(SchedulerWeekView);
            SchedulerWeekView.DataBind();

            SchedulerDataHelper.SetupDefaultMappings(SchedulerMonthView);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerMonthView, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerMonthView);
            SchedulerDataHelper.SetupLabels(SchedulerMonthView);
            SchedulerMonthView.DataBind();

            SchedulerDemoUtils.ApplyDefaults(this, SchedulerTimelineView);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerTimelineView);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerTimelineView, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerTimelineView);
            SchedulerDataHelper.SetupLabels(SchedulerTimelineView);
            SchedulerTimelineView.DataBind();

            SchedulerDataHelper.SetupDefaultMappings(SchedulerAgendaView);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerAgendaView, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerAgendaView);
            SchedulerDataHelper.SetupLabels(SchedulerAgendaView);
            SchedulerAgendaView.DataBind();
        }
    }
}
