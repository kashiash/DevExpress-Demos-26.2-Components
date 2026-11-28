using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class PagingAndScrolling_EndlessPaging: Page {
        protected void Page_Load(object sender, System.EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(GridView);
        }
    }
}
