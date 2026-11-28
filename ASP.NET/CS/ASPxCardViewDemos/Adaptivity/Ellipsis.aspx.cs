using System;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Ellipsis : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            CardView.SettingsBehavior.AllowEllipsisInText = EnableEllipsisCheckBox.Checked;
            DemoHelper.Instance.ControlAreaMinWidth = Unit.Pixel(450);
            EnableEllipsisCheckBox.Theme = DemoHelper.Instance.Theme;
        }
    }
}
