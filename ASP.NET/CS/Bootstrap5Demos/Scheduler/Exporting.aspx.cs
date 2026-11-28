using System;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Scheduler_Exporting : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            SchedulerDemoUtils.ApplyDefaults(this, SchedulerExport);
            SchedulerDataHelper.SetupCustomEventsMappings(SchedulerExport);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerExport, DataSourceExport.AppointmentDataSource);
            DataSourceExport.AttachTo(SchedulerExport);
            SchedulerExport.DataBind();

            SchedulerDemoUtils.ApplyDefaults(this, SchedulerImport);
            SchedulerDataHelper.SetupCustomEventsMappings(SchedulerImport);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerImport, DataSourceImport.AppointmentDataSource);
            DataSourceImport.AttachTo(SchedulerImport);
            SchedulerImport.DataBind();
        }
    }
}
