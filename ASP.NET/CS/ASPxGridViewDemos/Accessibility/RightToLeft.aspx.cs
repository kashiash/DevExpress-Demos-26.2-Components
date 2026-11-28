using System;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class Accessibility_RightToLeft : Page {

        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);

            if(!IsPostBack)
                grid.StartEdit(2);
        }
    }
}
