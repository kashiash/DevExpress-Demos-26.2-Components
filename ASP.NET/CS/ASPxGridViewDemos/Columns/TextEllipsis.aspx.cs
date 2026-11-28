using System;

namespace DevExpress.Web.Demos {
    public partial class Columns_TextEllipsis : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);
        }
    }
}
