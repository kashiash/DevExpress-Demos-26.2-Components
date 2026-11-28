using System;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Scheduler_Customization : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            SchedulerDemoUtils.ApplyDefaults(this, SchedulerCustomEditForm);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerCustomEditForm);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerCustomEditForm, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerCustomEditForm);
            SchedulerDataHelper.SetupLabels(SchedulerCustomEditForm);
            SchedulerCustomEditForm.DataBind();

            SchedulerDemoUtils.ApplyDefaults(this, SchedulerCustomAppointments);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerCustomAppointments);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerCustomAppointments);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerCustomAppointments, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerCustomAppointments);
            SchedulerDataHelper.SetupLabels(SchedulerCustomAppointments);
            SchedulerCustomAppointments.DataBind();

            SchedulerDemoUtils.ApplyDefaults(this, SchedulerCustomContextMenu);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerCustomContextMenu);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerCustomContextMenu);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerCustomContextMenu, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerCustomContextMenu);
            SchedulerDataHelper.SetupLabels(SchedulerCustomContextMenu);
            SchedulerCustomContextMenu.DataBind();
        }
    }
}
