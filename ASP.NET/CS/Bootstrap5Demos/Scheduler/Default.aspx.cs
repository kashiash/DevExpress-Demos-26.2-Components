using System;
using System.Web.UI;
using DevExpress.Web.Demos.Bootstrap;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Scheduler_Overview : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            SchedulerDemoUtils.ApplyDefaults(this, SchedulerOverview);
            SchedulerDemoUtils.ApplyWorkTime(this, SchedulerOverview);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerOverview);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerOverview, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerOverview);
            SchedulerDataHelper.SetupLabels(SchedulerOverview);
            SchedulerOverview.DataBind();
        }
    }
}
