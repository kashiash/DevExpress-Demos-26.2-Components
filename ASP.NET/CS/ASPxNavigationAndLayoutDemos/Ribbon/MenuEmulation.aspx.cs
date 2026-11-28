using System;
using System.Web.UI;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Ribbon_MenuEmulation : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = System.Web.UI.WebControls.Unit.Pixel(720);
            AdaptiveLayoutCheckBox.Theme = DemoHelper.Instance.Theme;
        }
    }
}
