using System;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class Selection_Selection : Page {
        protected void Page_Init(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);
        }
    }
}
