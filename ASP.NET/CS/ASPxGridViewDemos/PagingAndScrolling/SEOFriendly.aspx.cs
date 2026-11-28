using System;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class PagingAndScrolling_SEOFriendly : Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);
        }
    }
}
