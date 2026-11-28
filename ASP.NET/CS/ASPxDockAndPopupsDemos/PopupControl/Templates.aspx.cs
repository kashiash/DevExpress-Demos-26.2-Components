using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class PopupControl_Templates : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            Utils.RegisterCssLink(this, "~/PopupControl/CSS/Templates.css");
            Utils.RegisterCssLink(this, "~/PopupControl/CSS/Colors/GrayColor.css", "lColorCSS");
        }
    }
}
