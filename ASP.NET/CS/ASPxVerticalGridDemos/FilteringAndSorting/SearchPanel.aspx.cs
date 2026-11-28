using System;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Filtering_SearchPanel : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1275);
            VerticalGrid.Settings.HeaderAreaWidth = Utils.IsLargeTheme ? 210 : 150;
            if(!IsPostBack)
                VerticalGrid.SearchPanelFilter = "an";
        }
    }
}
