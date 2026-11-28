using DevExpress.Web.Demos;
using System;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class Templates_CardView : Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);
            chkShowHeaders.Theme = DemoHelper.Instance.Theme;
        }
        protected void chkShowHeaders_CheckedChanged(object sender, EventArgs e) {
            grid.Settings.ShowColumnHeaders = chkShowHeaders.Checked;
        }
    }
}
