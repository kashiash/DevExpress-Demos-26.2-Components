using System;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Scheduler_Reporting : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            SchedulerDemoUtils.ApplyDefaults(this, SchedulerDailyStyle);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerDailyStyle);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerDailyStyle);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerDailyStyle, AppointmentDataSource);
            SchedulerDailyStyle.DataBind();

            SchedulerDemoUtils.ApplyDefaults(this, SchedulerWeeklyStyle);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerWeeklyStyle);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerWeeklyStyle);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerWeeklyStyle, AppointmentDataSource);
            SchedulerWeeklyStyle.DataBind();

            SchedulerDemoUtils.ApplyDefaults(this, SchedulerMonthlyStyle);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerMonthlyStyle);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerMonthlyStyle);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerMonthlyStyle, AppointmentDataSource);
            SchedulerMonthlyStyle.DataBind();
        }
    }
}
