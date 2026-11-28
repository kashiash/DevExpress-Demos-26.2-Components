using System;
using System.IO;
using System.Linq;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Scheduler_Templates : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            SchedulerDemoUtils.ApplyDefaults(this, SchedulerAppointmentTemplate);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerAppointmentTemplate);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerAppointmentTemplate);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerAppointmentTemplate, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerAppointmentTemplate);
            SchedulerDataHelper.SetupLabels(SchedulerAppointmentTemplate);
            SchedulerAppointmentTemplate.DataBind();

            SchedulerDemoUtils.ApplyDefaults(this, SchedulerDateHeaderTemplate);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerDateHeaderTemplate);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerDateHeaderTemplate);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerDateHeaderTemplate, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerDateHeaderTemplate);
            SchedulerDataHelper.SetupLabels(SchedulerDateHeaderTemplate);
            SchedulerDateHeaderTemplate.DataBind();

            SchedulerDemoUtils.ApplyDefaults(this, SchedulerResourceHeaderTemplate);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerResourceHeaderTemplate);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerResourceHeaderTemplate);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerResourceHeaderTemplate, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerResourceHeaderTemplate);
            SchedulerDataHelper.SetupLabels(SchedulerResourceHeaderTemplate);
            SchedulerResourceHeaderTemplate.DataBind();
        }
    }
}
