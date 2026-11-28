using System;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class Rows_AlternatingRows : Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);
        }
    }
}
