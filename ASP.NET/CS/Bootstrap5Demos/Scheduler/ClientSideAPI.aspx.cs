using System;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Scheduler_ClientSideAPI : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            SchedulerDemoUtils.ApplyDefaults(this, SchedulerClientSideEvents);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerClientSideEvents);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerClientSideEvents);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerClientSideEvents, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerClientSideEvents);
            SchedulerDataHelper.SetupLabels(SchedulerClientSideEvents);
            SchedulerClientSideEvents.DataBind();

            SchedulerDemoUtils.ApplyDefaults(this, SchedulerAppointmentSelectionAPI);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerAppointmentSelectionAPI);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerAppointmentSelectionAPI);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerAppointmentSelectionAPI, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerAppointmentSelectionAPI);
            SchedulerDataHelper.SetupLabels(SchedulerAppointmentSelectionAPI);
            SchedulerAppointmentSelectionAPI.DataBind();

            SchedulerDemoUtils.ApplyDefaults(this, SchedulerActiveViewChangingAPI);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerActiveViewChangingAPI);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerActiveViewChangingAPI);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerActiveViewChangingAPI, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerActiveViewChangingAPI);
            SchedulerDataHelper.SetupLabels(SchedulerActiveViewChangingAPI);
            SchedulerActiveViewChangingAPI.DataBind();
        }
    }
}
