using System;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Scheduler_Miscellaneous : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            SchedulerDemoUtils.ApplyDefaults(this, SchedulerTimeZones);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerTimeZones);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerTimeZones);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerTimeZones, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerTimeZones);
            SchedulerDataHelper.SetupLabels(SchedulerTimeZones);
            SchedulerTimeZones.DataBind();

            SchedulerDemoUtils.ApplyDefaults(this, SchedulerReminders, true);
            SchedulerDataHelper.SetupCustomEventsMappings(SchedulerReminders);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerReminders, DataSourceReminders.AppointmentDataSource);
            DataSourceReminders.AttachTo(SchedulerReminders, true);
            SchedulerReminders.DataBind();

            SchedulerDemoUtils.ApplyDefaults(this, SchedulerResourceSharing);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerResourceSharing);
            SchedulerDataHelper.SetupCustomEventsMappings(SchedulerResourceSharing);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerResourceSharing, DataSourceResourceSharing.AppointmentDataSource);
            DataSourceResourceSharing.AttachTo(SchedulerResourceSharing);
            SchedulerResourceSharing.DataBind();

            SchedulerDemoUtils.ApplyDefaults(this, SchedulerFloatingActionButton);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerFloatingActionButton);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerFloatingActionButton);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerFloatingActionButton, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerFloatingActionButton);
            SchedulerDataHelper.SetupLabels(SchedulerFloatingActionButton);
            SchedulerFloatingActionButton.DataBind();
        }
    }
}
