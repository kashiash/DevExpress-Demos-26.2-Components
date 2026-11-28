using System;
using System.Web.UI;
using DevExpress.Web.ASPxScheduler;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Miscellaneous_ClientRenderingMode : System.Web.UI.Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            cbEnableClientRender.Theme = DemoHelper.Instance.Theme;
            FormLayout.Theme = DemoHelper.Instance.Theme;
            CommandNameLabel.Theme = DemoHelper.Instance.Theme;
            TimeLabel.Theme = DemoHelper.Instance.Theme;
        }
        protected void Page_Load(object sender, EventArgs e) {
            SchedulerDemoUtils.ApplyDefaults(this, DemoScheduler);
            DataHelper.SetupDefaultMappings(DemoScheduler);
            DataHelper.ProvideRowInsertion(DemoScheduler, AppointmentDataSource);
            DataHelper.SetupStatuses(DemoScheduler);
            DataHelper.SetupLabels(DemoScheduler);
            if(!IsPostBack)
                cbEnableClientRender.Checked = DemoScheduler.EnableClientRender;
            else
                DemoScheduler.EnableClientRender = cbEnableClientRender.Checked;
            DemoScheduler.DataBind();

        }
    }
}
