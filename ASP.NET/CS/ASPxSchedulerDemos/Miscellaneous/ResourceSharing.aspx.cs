using DevExpress.Web.Demos;
using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Miscellaneous_ResourceSharing : System.Web.UI.Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
        }
        protected void Page_Load(object sender, EventArgs e) {
            SchedulerDemoUtils.ApplyDefaults(this, ASPxScheduler1);
            DataHelper.SetupCustomEventsMappings(ASPxScheduler1);
            DataHelper.ProvideRowInsertion(ASPxScheduler1, DataSource1.AppointmentDataSource);
            DataSource1.AttachTo(ASPxScheduler1);
        }
    }
}
