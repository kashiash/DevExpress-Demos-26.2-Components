using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Scheduler_Adaptivity_AdaptiveLayout : System.Web.UI.UserControl {
        protected void Page_Load(object sender, EventArgs e) {
            SchedulerDemoUtils.ApplyDefaults(Page, SchedulerAdaptiveLayout);
            SchedulerDemoUtils.ApplyWorkTime(Page, SchedulerAdaptiveLayout);
            SchedulerDataHelper.SetupDefaultMappings(SchedulerAdaptiveLayout);
            SchedulerDataHelper.ProvideRowInsertion(SchedulerAdaptiveLayout, AppointmentDataSource);
            SchedulerDataHelper.SetupStatuses(SchedulerAdaptiveLayout);
            SchedulerDataHelper.SetupLabels(SchedulerAdaptiveLayout);
            SchedulerAdaptiveLayout.DataBind();
        }
    }
}
