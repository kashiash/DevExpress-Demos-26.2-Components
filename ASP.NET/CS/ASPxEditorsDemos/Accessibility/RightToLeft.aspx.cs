using DevExpress.Web.Demos;
using System;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Accessibility_RightToLeft : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(464);
        }
    }
}
