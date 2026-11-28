using System;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Filtering_SearchPanel : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid);

            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1450);
            if(!IsPostBack)
                Grid.SearchPanelFilter = "an";
        }
    }
}
