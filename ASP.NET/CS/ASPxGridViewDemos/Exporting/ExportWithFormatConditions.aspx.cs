using System;

namespace DevExpress.Web.Demos {
    public partial class Exporting_ExportWithFormatConditions : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid);
        }
    }
}
