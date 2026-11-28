using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Filtering_FilterRow : Page {

        protected void Page_Load(object sender, EventArgs e) {
            TreeList.Settings.ShowFilterRowMenu = chkFilterRowMenu.Checked;
            TreeList.SettingsBehavior.FilterRowMode = (GridViewFilterRowMode)Enum.Parse(typeof(GridViewFilterRowMode), filterRowModeCombo.Text, true);
            filterRowModeCombo.Theme = DemoHelper.Instance.Theme;
            chkFilterRowMenu.Theme = DemoHelper.Instance.Theme;
        }
    }
}
