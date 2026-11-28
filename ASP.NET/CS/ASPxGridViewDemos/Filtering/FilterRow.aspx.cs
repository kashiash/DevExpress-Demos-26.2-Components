using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Filtering_FilterRow : Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid);

            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1400);
            filterRowModeCombo.Theme = DemoHelper.Instance.Theme;
            chkFilterRowMenu.Theme = DemoHelper.Instance.Theme;
        }

        protected void Grid_Load(object sender, EventArgs e) {
            Grid.Settings.ShowFilterRowMenu = chkFilterRowMenu.Checked;
            Grid.SettingsBehavior.FilterRowMode = (GridViewFilterRowMode)Enum.Parse(typeof(GridViewFilterRowMode), filterRowModeCombo.Text, true);
        }
    }
}
